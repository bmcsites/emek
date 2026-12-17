"""Reduce an AI character to a game-ready mesh and bake its textures.
blender --background --python make_lowpoly.py -- <in.glb> <out_dir> <id> [ratio] [tex_size]
Outputs in out_dir: <id>_low.blend, <id>_mixamo.fbx, <id>_basecolor.png, <id>_normal.png
"""
import bpy, sys, os, time
argv = sys.argv[sys.argv.index('--')+1:]
src, out, cid = os.path.abspath(argv[0]), os.path.abspath(argv[1]), argv[2]
ratio = float(argv[3]) if len(argv) > 3 else 0.06
size = int(argv[4]) if len(argv) > 4 else 2048
os.makedirs(out, exist_ok=True)
t0 = time.time()
bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.gltf(filepath=src)
sc = bpy.context.scene
arm = next(o for o in sc.objects if o.type == 'ARMATURE')
high = next(o for o in sc.objects if o.type == 'MESH')
if arm.animation_data: arm.animation_data.action = None
for pb in arm.pose.bones: pb.matrix_basis.identity()
bpy.context.view_layer.update()
# freeze high mesh in rest pose, detach from rig
for m in list(high.modifiers): high.modifiers.remove(m)
mw = high.matrix_world.copy(); high.parent = None; high.matrix_world = mw
bpy.context.view_layer.objects.active = high
for o in sc.objects: o.select_set(o == high)
bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
bpy.data.objects.remove(arm)
# low = decimated copy
low = high.copy(); low.data = high.data.copy(); low.name = f'{cid}'; low.data.name = f'{cid}_mesh'
sc.collection.objects.link(low)
low.vertex_groups.clear()
voxel = float(os.environ.get('VOXEL', '0.004'))
target = int(os.environ.get('TRIS', '30000'))
if voxel > 0:
    rm = low.modifiers.new('rm', 'REMESH'); rm.mode = 'VOXEL'; rm.voxel_size = voxel; rm.use_smooth_shade = True
    bpy.context.view_layer.objects.active = low
    for o in sc.objects: o.select_set(o == low)
    bpy.ops.object.modifier_apply(modifier='rm')
    print('REMESH tris', sum(len(p.vertices)-2 for p in low.data.polygons), f'{time.time()-t0:.0f}s')
cur = sum(len(p.vertices)-2 for p in low.data.polygons)
d = low.modifiers.new('dec', 'DECIMATE'); d.ratio = min(1.0, target / cur)
bpy.context.view_layer.objects.active = low
for o in sc.objects: o.select_set(o == low)
bpy.ops.object.modifier_apply(modifier='dec')
bpy.ops.object.shade_smooth()
print('LOW tris', sum(len(p.vertices)-2 for p in low.data.polygons), f'{time.time()-t0:.0f}s')
# fresh UVs
while low.data.uv_layers: low.data.uv_layers.remove(low.data.uv_layers[0])
low.data.uv_layers.new(name='UVMap')
bpy.ops.object.mode_set(mode='EDIT'); bpy.ops.mesh.select_all(action='SELECT')
bpy.ops.uv.smart_project(angle_limit=float(os.environ.get('UVANGLE','1.3')), island_margin=0.003, area_weight=0.0)
bpy.ops.uv.pack_islands(margin=0.004)
bpy.ops.object.mode_set(mode='OBJECT')
# bake targets
mat = bpy.data.materials.new(f'{cid}_mat'); mat.use_nodes = True
low.data.materials.clear(); low.data.materials.append(mat)
nt = mat.node_tree; bsdf = nt.nodes['Principled BSDF']
imgs = {}
for kind in ('basecolor', 'normal'):
    im = bpy.data.images.new(f'{cid}_{kind}', size, size, alpha=False)
    if kind == 'normal': im.colorspace_settings.name = 'Non-Color'
    imgs[kind] = im
tex_c = nt.nodes.new('ShaderNodeTexImage'); tex_c.image = imgs['basecolor']
tex_n = nt.nodes.new('ShaderNodeTexImage'); tex_n.image = imgs['normal']
sc.render.engine = 'CYCLES'; sc.cycles.samples = 4; sc.cycles.device = 'CPU'
bk = sc.render.bake; bk.use_selected_to_active = True; bk.cage_extrusion = float(os.environ.get("CAGE","0.03")); bk.max_ray_distance = float(os.environ.get("RAY","0.08")); bk.margin = 8
for o in sc.objects: o.select_set(o in (high, low))
bpy.context.view_layer.objects.active = low
for kind, btype in (('basecolor', 'DIFFUSE'), ('normal', 'NORMAL')):
    nt.nodes.active = tex_c if kind == 'basecolor' else tex_n
    if btype == 'DIFFUSE':
        bpy.ops.object.bake(type='DIFFUSE', pass_filter={'COLOR'})
    else:
        bpy.ops.object.bake(type='NORMAL', normal_space='TANGENT')
    p = os.path.join(out, f'{cid}_{kind}.png'); imgs[kind].filepath_raw = p; imgs[kind].file_format = 'PNG'; imgs[kind].save()
    print('BAKED', kind, f'{time.time()-t0:.0f}s')
# final material
nt.links.new(tex_c.outputs['Color'], bsdf.inputs['Base Color'])
nm = nt.nodes.new('ShaderNodeNormalMap'); nt.links.new(tex_n.outputs['Color'], nm.inputs['Color']); nt.links.new(nm.outputs['Normal'], bsdf.inputs['Normal'])
bsdf.inputs['Roughness'].default_value = 0.55; bsdf.inputs['Metallic'].default_value = 0.0
bpy.data.objects.remove(high)
bpy.data.orphans_purge(do_local_ids=True, do_linked_ids=True, do_recursive=True)
for im in imgs.values(): im.filepath = os.path.join(out, f'{im.name}.png')
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(out, f'{cid}_low.blend'), relative_remap=True)
for o in sc.objects: o.select_set(o == low)
bpy.ops.export_scene.fbx(filepath=os.path.join(out, f'{cid}_mixamo.fbx'), use_selection=True, path_mode='COPY', embed_textures=True, object_types={'MESH'})
print('DONE', f'{time.time()-t0:.0f}s')
