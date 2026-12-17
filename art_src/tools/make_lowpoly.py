"""Turn an AI-generated character glb into a game-ready, Mixamo-ready mesh.

blender --background --factory-startup --python make_lowpoly.py -- <in.glb> <out_dir> <id>

Steps:
 1. import, keep the biggest mesh, reset to rest pose
 2. low = voxel remesh + decimate of the rest-pose mesh (clean surface, few triangles)
 3. copy the rig weights to low, raise both meshes to a T-pose with the original rig
 4. on low: delete faces that stretched a lot (the cloth web between arm and torso), fill the holes
 5. new UVs on low, bake base colour + normal from the posed original
 6. put the pivot at the feet, save .blend, export FBX with embedded textures

Env overrides: TRIS (30000), VOXEL (0.004), STRETCH (2.0), TEX (2048), TPOSE (1), ARM_ANGLE (40), WEIGHTS (auto|transfer)
"""
import bpy, bmesh, json, math, mathutils, os, sys, time

argv = sys.argv[sys.argv.index('--') + 1:]
src, out, cid = os.path.abspath(argv[0]), os.path.abspath(argv[1]), argv[2]
TRIS = int(os.environ.get('TRIS', '30000'))
VOXEL = float(os.environ.get('VOXEL', '0.004'))
CAGE = float(os.environ.get('CAGE', '0.03'))  # bake: how far outside the low mesh rays start
RAY = float(os.environ.get('RAY', '0.08'))  # bake: max ray length
STRETCH = float(os.environ.get('STRETCH', '2.0'))
HIGH_STRETCH = float(os.environ.get('HIGH_STRETCH', '2.0'))
WEB_SHADE = float(os.environ.get('WEB_SHADE', '0.7'))  # darken the armpit patch a little, like a shadow
TEX = int(os.environ.get('TEX', '2048'))
TPOSE = os.environ.get('TPOSE', '1') == '1'
ARM_ANGLE = float(os.environ.get('ARM_ANGLE', '40'))  # degrees below horizontal; 0 = T-pose, 45 = A-pose
WEIGHTS = os.environ.get('WEIGHTS', 'auto')  # transfer = original rig weights, auto = Blender bone heat
os.makedirs(out, exist_ok=True)
t0 = time.time()
def log(*a): print('LOG', *a, f'[{time.time() - t0:.0f}s]')
def tris(o): return sum(len(p.vertices) - 2 for p in o.data.polygons)
def only(*objs, active=None):
    for o in bpy.context.scene.objects: o.select_set(o in objs)
    bpy.context.view_layer.objects.active = active or objs[0]

bpy.ops.wm.read_factory_settings(use_empty=True)
bpy.ops.import_scene.gltf(filepath=src)
sc = bpy.context.scene
arm = next(o for o in sc.objects if o.type == 'ARMATURE')
meshes = sorted((o for o in sc.objects if o.type == 'MESH'), key=lambda o: len(o.data.vertices), reverse=True)
high = meshes[0]
for extra in meshes[1:]:
    log('removed extra object', extra.name)
    bpy.data.objects.remove(extra)
if arm.animation_data: arm.animation_data.action = None
for pb in arm.pose.bones: pb.matrix_basis.identity()
bpy.context.view_layer.update()

# optional: move arm joints to measured positions (joints.json next to the output)
jpath = os.path.join(out, 'joints.json')
if os.path.exists(jpath):
    import json
    J = json.load(open(jpath, encoding='utf-8'))
    only(arm); bpy.ops.object.mode_set(mode='EDIT')
    eb = arm.data.edit_bones
    inv = arm.matrix_world.inverted()
    for side, sx in (('Left', 1), ('Right', -1)):
        P = {k: inv @ mathutils.Vector((sx * v[0], v[1], v[2])) for k, v in J.items() if isinstance(v, list)}
        eb[f'mixamorig:{side}Shoulder'].tail = P['Arm']
        eb[f'mixamorig:{side}Arm'].head = P['Arm']; eb[f'mixamorig:{side}Arm'].tail = P['ForeArm']
        eb[f'mixamorig:{side}ForeArm'].head = P['ForeArm']; eb[f'mixamorig:{side}ForeArm'].tail = P['Hand']
        eb[f'mixamorig:{side}Hand'].head = P['Hand']; eb[f'mixamorig:{side}Hand'].tail = P['HandTail']
    bpy.ops.object.mode_set(mode='OBJECT')
    for pb in arm.pose.bones: pb.matrix_basis.identity()
    bpy.context.view_layer.update()
    log('arm joints moved from', jpath)

# 2. low-poly copy of the rest-pose surface
low = high.copy(); low.data = high.data.copy(); low.name = cid; low.data.name = f'{cid}_mesh'
sc.collection.objects.link(low)
for m in list(low.modifiers): low.modifiers.remove(m)
low.vertex_groups.clear()
only(low)
rm = low.modifiers.new('rm', 'REMESH'); rm.mode = 'VOXEL'; rm.voxel_size = VOXEL
bpy.ops.object.modifier_apply(modifier='rm')
d = low.modifiers.new('dec', 'DECIMATE'); d.ratio = min(1.0, TRIS / tris(low))
bpy.ops.object.modifier_apply(modifier='dec')
log('low tris', tris(low))

# 3. weights + T-pose
if TPOSE:
    def transfer_weights(dst, src_obj):
        dt = dst.modifiers.new('dt', 'DATA_TRANSFER'); dt.object = src_obj
        dt.use_vert_data = True; dt.data_types_verts = {'VGROUP_WEIGHTS'}; dt.vert_mapping = 'POLYINTERP_NEAREST'
        dt.layers_vgroup_select_src = 'ALL'; dt.layers_vgroup_select_dst = 'NAME'
        only(dst); bpy.ops.object.datalayout_transfer(modifier='dt'); bpy.ops.object.modifier_apply(modifier='dt')
    if WEIGHTS == 'auto':
        # Blender bone-heat weights on the clean low mesh; the sleeve then follows the arm
        only(low, arm, active=arm); bpy.ops.object.parent_set(type='ARMATURE_AUTO')
        for m in [x for x in low.modifiers if x.type == 'ARMATURE']: m.name = 'arm'
        # keep torso cloth off the arm bones: below the armpit and inside the torso width
        jp = os.path.join(out, 'joints.json')
        JJ = json.load(open(jp, encoding='utf-8')) if os.path.exists(jp) else {}
        if 'TorsoX' in JJ and 'ArmpitZ' in JJ:
            inv = arm.matrix_world.inverted()
            armg = [g.index for g in low.vertex_groups if any(k in g.name for k in ('Shoulder', 'Arm', 'Hand'))]
            spine = low.vertex_groups.get('mixamorig:Spine2') or low.vertex_groups.get('mixamorig:Spine1')
            fixed = 0
            for v in low.data.vertices:
                co = low.matrix_world @ v.co
                if abs(co.x) < JJ['TorsoX'] and co.z < JJ['ArmpitZ']:
                    w_arm = sum(g.weight for g in v.groups if g.group in armg)
                    if w_arm > 0:
                        for gi in armg: low.vertex_groups[gi].remove([v.index])
                        if not any(g.weight > 0 for g in v.groups) and spine: spine.add([v.index], 1.0, 'REPLACE')
                        fixed += 1
            only(low); bpy.ops.object.mode_set(mode='WEIGHT_PAINT'); bpy.ops.object.vertex_group_normalize_all(lock_active=False); bpy.ops.object.mode_set(mode='OBJECT')
            log('torso verts taken off the arm bones', fixed)
        # give the original the same weights so both deform identically for the bake
        for m in [x for x in high.modifiers if x.type == 'ARMATURE']: high.modifiers.remove(m)
        high.vertex_groups.clear(); transfer_weights(high, low)
        hm = high.modifiers.new('arm', 'ARMATURE'); hm.object = arm
    else:
        transfer_weights(low, high)
        am = low.modifiers.new('arm', 'ARMATURE'); am.object = arm
    rest_area = [p.area for p in low.data.polygons]
    rest_area_high = [p.area for p in high.data.polygons]
    for side in ('Left', 'Right'):
        for b in ('Arm', 'ForeArm', 'Hand'):
            pb = arm.pose.bones[f'mixamorig:{side}{b}']
            bpy.context.view_layer.update()
            v = (pb.tail - pb.head).normalized()
            sx = 1 if side == 'Left' else -1  # Left arm points to +X in this rig
            q = v.rotation_difference(mathutils.Vector((sx * math.cos(math.radians(ARM_ANGLE)), 0, -math.sin(math.radians(ARM_ANGLE)))))
            m = pb.matrix.copy(); head = m.translation.copy()
            nm = q.to_matrix().to_4x4() @ m; nm.translation = head
            pb.matrix = nm
    bpy.context.view_layer.update()
    for o in (high, low):
        only(o)
        for mod in [x for x in o.modifiers if x.type == 'ARMATURE']:
            bpy.ops.object.modifier_apply(modifier=mod.name)
    # the stretched web on the original carries a smeared texture: paint it with the average colour around it
    hb = bmesh.new(); hb.from_mesh(high.data); hb.faces.ensure_lookup_table()
    hweb = {f for f in hb.faces if rest_area_high[f.index] > 1e-12 and f.calc_area() / rest_area_high[f.index] > HIGH_STRETCH}
    src_img = None
    for ms in high.material_slots:
        if ms.material and ms.material.node_tree:
            for n in ms.material.node_tree.nodes:
                if n.type == 'TEX_IMAGE' and n.image and n.image.colorspace_settings.name.lower().startswith('srgb'):
                    src_img = src_img or n.image
    if hweb and src_img:
        W, H = src_img.size; px = src_img.pixels[:]
        uv = hb.loops.layers.uv.active
        def sample(f):
            u = sum(l[uv].uv.x for l in f.loops) / len(f.loops); v = sum(l[uv].uv.y for l in f.loops) / len(f.loops)
            i = (int(min(max(v, 0), 0.9999) * H) * W + int(min(max(u, 0), 0.9999) * W)) * 4
            return px[i], px[i + 1], px[i + 2]
        # each connected patch gets the average colour of its own surroundings (shirt stays shirt, skin stays skin)
        left = set(hweb); mats = {}; npatch = 0
        while left:
            seed = left.pop(); patch = {seed}; stack = [seed]
            while stack:
                f = stack.pop()
                for e in f.edges:
                    for g in e.link_faces:
                        if g in left: left.discard(g); patch.add(g); stack.append(g)
            ring = set(); frontier = set(patch)
            for _ in range(4):
                frontier = {g for f in frontier for e in f.edges for g in e.link_faces} - hweb - ring
                ring |= frontier
            if not ring: continue
            cs = [sample(f) for f in ring]
            col = tuple(round(((sum(c[k] for c in cs) / len(cs)) ** 2.2) * WEB_SHADE, 2) for k in range(3))
            if col not in mats:
                m = bpy.data.materials.new('web_flat'); m.use_nodes = True
                m.node_tree.nodes['Principled BSDF'].inputs['Base Color'].default_value = (*col, 1)
                high.data.materials.append(m); mats[col] = len(high.data.materials) - 1
            for f in patch: f.material_index = mats[col]
            npatch += 1
        hb.to_mesh(high.data)
        log('web faces on original painted', len(hweb), 'patches', npatch, 'colours', len(mats))
    hb.free()
    # 4. remove the stretched web on low and close the holes
    bm = bmesh.new(); bm.from_mesh(low.data); bm.faces.ensure_lookup_table()
    web = [f for f in bm.faces if rest_area[f.index] > 1e-12 and f.calc_area() / rest_area[f.index] > STRETCH]
    bmesh.ops.delete(bm, geom=web, context='FACES')
    # loose bits that the cut left floating
    bm.faces.ensure_lookup_table(); seen = set(); parts = []
    for f in bm.faces:
        if f in seen: continue
        stack, comp = [f], []; seen.add(f)
        while stack:
            g = stack.pop(); comp.append(g)
            for e in g.edges:
                for h in e.link_faces:
                    if h not in seen: seen.add(h); stack.append(h)
        parts.append(comp)
    parts.sort(key=len, reverse=True)
    loose = [g for comp in parts[1:] if len(comp) < 0.02 * len(parts[0]) for g in comp]
    bmesh.ops.delete(bm, geom=loose, context='FACES')
    new_faces = []
    for _ in range(12):
        # trim spikes (faces with two open sides), then fill whatever loops closed
        spikes = [f for f in bm.faces if sum(1 for e in f.edges if e.is_boundary) >= 2]
        if spikes: bmesh.ops.delete(bm, geom=spikes, context='FACES')
        loose_e = [e for e in bm.edges if not e.link_faces]
        if loose_e: bmesh.ops.delete(bm, geom=loose_e, context='EDGES')
        loose_v = [v for v in bm.verts if not v.link_edges]
        if loose_v: bmesh.ops.delete(bm, geom=loose_v, context='VERTS')
        filled = bmesh.ops.holes_fill(bm, edges=[e for e in bm.edges if e.is_boundary], sides=0)['faces']
        if filled: new_faces += bmesh.ops.triangulate(bm, faces=filled)['faces']
        if not spikes and not filled: break
    new_faces = [f for f in new_faces if f.is_valid]
    holes = {'faces': new_faces}
    new_verts = {v for f in new_faces for v in f.verts}
    # smooth the patches and a ring around them so the cut edge is not jagged
    ring = set(new_verts)
    for _ in range(2):
        ring |= {w for v in list(ring) for e in v.link_edges for w in e.verts}
    for _ in range(int(os.environ.get('SMOOTH', '6'))):
        bmesh.ops.smooth_vert(bm, verts=list(ring), factor=0.5, use_axis_x=True, use_axis_y=True, use_axis_z=True)
    open_edges = sum(1 for e in bm.edges if e.is_boundary)
    bm.to_mesh(low.data); bm.free()
    log('open edges left', open_edges)
    log('web faces removed', len(web), 'loose', len(loose), 'hole patches', len(holes['faces']))
    low.vertex_groups.clear()
    if os.environ.get('REMESH2', '0') == '1':
        # second pass in T-pose: closes the cut cleanly now that the arms are away from the body
        for m in list(low.modifiers): low.modifiers.remove(m)
        only(low)
        rm = low.modifiers.new('rm2', 'REMESH'); rm.mode = 'VOXEL'; rm.voxel_size = VOXEL
        bpy.ops.object.modifier_apply(modifier='rm2')
        d = low.modifiers.new('dec2', 'DECIMATE'); d.ratio = min(1.0, TRIS / tris(low))
        bpy.ops.object.modifier_apply(modifier='dec2')
        log('second remesh, tris', tris(low))

# detach everything from the rig
for o in (high, low):
    for m in list(o.modifiers): o.modifiers.remove(m)
    mw = o.matrix_world.copy(); o.parent = None; o.matrix_world = mw
bpy.data.objects.remove(arm)
only(low); bpy.ops.object.shade_smooth()

# 5. UVs + bake
while low.data.uv_layers: low.data.uv_layers.remove(low.data.uv_layers[0])
low.data.uv_layers.new(name='UVMap')
only(low); bpy.ops.object.mode_set(mode='EDIT'); bpy.ops.mesh.select_all(action='SELECT')
bpy.ops.uv.smart_project(angle_limit=1.3, island_margin=0.003, area_weight=0.0)
bpy.ops.uv.pack_islands(margin=0.003)
bpy.ops.object.mode_set(mode='OBJECT')
mat = bpy.data.materials.new(f'{cid}_mat'); mat.use_nodes = True
low.data.materials.clear(); low.data.materials.append(mat)
nt = mat.node_tree; bsdf = nt.nodes['Principled BSDF']
imgs, nodes = {}, {}
for kind in ('basecolor', 'normal'):
    im = bpy.data.images.new(f'{cid}_{kind}', TEX, TEX, alpha=False)
    if kind == 'normal': im.colorspace_settings.name = 'Non-Color'
    n = nt.nodes.new('ShaderNodeTexImage'); n.image = im
    imgs[kind], nodes[kind] = im, n
sc.render.engine = 'CYCLES'; sc.cycles.samples = 4; sc.cycles.device = 'CPU'
bk = sc.render.bake; bk.use_selected_to_active = True; bk.cage_extrusion = CAGE; bk.max_ray_distance = RAY; bk.margin = 8
only(high, low, active=low)
for kind in ('basecolor', 'normal'):
    nt.nodes.active = nodes[kind]
    if kind == 'basecolor': bpy.ops.object.bake(type='DIFFUSE', pass_filter={'COLOR'})
    else: bpy.ops.object.bake(type='NORMAL', normal_space='TANGENT')
    p = os.path.join(out, f'{cid}_{kind}.png'); imgs[kind].filepath_raw = p; imgs[kind].file_format = 'PNG'; imgs[kind].save()
    imgs[kind].filepath = p
log('baked')
nt.links.new(nodes['basecolor'].outputs['Color'], bsdf.inputs['Base Color'])
nm = nt.nodes.new('ShaderNodeNormalMap')
nt.links.new(nodes['normal'].outputs['Color'], nm.inputs['Color']); nt.links.new(nm.outputs['Normal'], bsdf.inputs['Normal'])
bsdf.inputs['Roughness'].default_value = 0.55; bsdf.inputs['Metallic'].default_value = 0.0
bpy.data.objects.remove(high)
bpy.data.orphans_purge(do_local_ids=True, do_linked_ids=True, do_recursive=True)

# 6. pivot at the feet, centred
co = [v.co for v in low.data.vertices]
off = mathutils.Vector(((min(c.x for c in co) + max(c.x for c in co)) / 2, (min(c.y for c in co) + max(c.y for c in co)) / 2, min(c.z for c in co)))
low.data.transform(mathutils.Matrix.Translation(-off)); low.location = (0, 0, 0)
log('pivot moved by', [round(x, 3) for x in off], 'dims', [round(x, 3) for x in low.dimensions])
bpy.ops.wm.save_as_mainfile(filepath=os.path.join(out, f'{cid}_low.blend'), relative_remap=True)
only(low)
bpy.ops.export_scene.fbx(filepath=os.path.join(out, f'{cid}_mixamo.fbx'), use_selection=True, path_mode='COPY', embed_textures=True, object_types={'MESH'})
log('DONE')
