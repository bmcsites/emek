# Build a stylized Matos from the 2D drawing (Assets/Character_selection/matos2.png).
# Run: blender --background --factory-startup --python art_src/tools/build_matos.py -- <outdir>
# Coordinates are written in drawing pixels (z = 1000 - y_px, x from body centre, -y = front),
# then scaled by S. Character faces -Y (Blender front view).
import bpy, bmesh, math, os, sys
from mathutils import Vector

OUT = os.path.abspath(sys.argv[sys.argv.index('--') + 1])
S = 1.135 / 980.0            # metres per drawing pixel (height ~1.135 m like the old model)
ARM_DOWN = math.radians(45)  # A-pose: arms 45 degrees below horizontal
RAD = 1.35                   # skin-modifier radii shrink under subdivision; compensate

bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene

def V(x, y, z): return Vector((x * S, y * S, z * S))

def srgb(r, g, b):
    f = lambda c: (c / 255) / 12.92 if c / 255 <= 0.04045 else ((c / 255 + 0.055) / 1.055) ** 2.4
    return (f(r), f(g), f(b), 1)

def mat(name, rgb, rough=0.85, image=None):
    m = bpy.data.materials.new(name); m.use_nodes = True
    b = m.node_tree.nodes['Principled BSDF']; b.inputs['Roughness'].default_value = rough
    if image is not None:
        t = m.node_tree.nodes.new('ShaderNodeTexImage'); t.image = image
        m.node_tree.links.new(t.outputs['Color'], b.inputs['Base Color'])
    else:
        b.inputs['Base Color'].default_value = srgb(*rgb)
    return m

def plaid_image(size=256, cells=8):
    img = bpy.data.images.new('matos_plaid', size, size)
    base, line, line2 = srgb(60, 84, 86), srgb(110, 136, 134), srgb(74, 98, 98)
    step = size // cells; px = []
    for y in range(size):
        for x in range(size):
            c = base
            if (x % step) < 3 or (y % step) < 3: c = line
            elif (x % step) in (step // 2, step // 2 + 1) or (y % step) in (step // 2, step // 2 + 1): c = line2
            px.extend(c)
    img.pixels = px
    img.filepath_raw = os.path.join(OUT, 'matos_plaid.png'); img.file_format = 'PNG'; img.save()
    return img

os.makedirs(OUT, exist_ok=True)
M = {
    'skin': mat('skin', (234, 163, 92)),
    'shirt': mat('shirt', None, image=plaid_image()),
    'tee': mat('tee', (46, 40, 20)),
    'pants': mat('pants', (40, 54, 49)),
    'shoe': mat('shoe', (80, 46, 15), 0.6),
    'dark': mat('dark', (25, 18, 12), 0.5),
    'beard': mat('beard', (150, 86, 42), 1.0),
    'text': mat('text', (196, 184, 132)),
    'brow': mat('brow', (120, 70, 35)),
}

def activate(o):
    bpy.ops.object.select_all(action='DESELECT'); o.select_set(True); bpy.context.view_layer.objects.active = o

def apply_all(o):
    activate(o)
    for m in list(o.modifiers): bpy.ops.object.modifier_apply(modifier=m.name)

def ellipsoid(name, loc, r, material, seg=24):
    bpy.ops.mesh.primitive_uv_sphere_add(segments=seg, ring_count=seg // 2, radius=1, location=loc)
    o = bpy.context.object; o.name = name; o.scale = r
    activate(o); bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
    o.data.materials.append(M[material])
    for p in o.data.polygons: p.use_smooth = True
    return o

# ---------- body: skin-modifier skeleton ----------
nodes, edges, radius, seg = [], [], [], []
def node(p, rx, ry=None):
    nodes.append(p); radius.append((rx * RAD * S, (ry if ry else rx) * RAD * S)); return len(nodes) - 1
def chain(tag, *ids):
    for a, b in zip(ids, ids[1:]): edges.append((a, b)); seg.append(tag)

pelvis = node(V(0, 0, 405), 110, 80)
waist = node(V(0, 0, 428), 112, 82)      # trousers waist
hem = node(V(0, 0, 440), 126, 92)        # shirt hem, a step wider than the trousers
belly = node(V(0, -4, 520), 124, 92)
chest = node(V(0, 0, 640), 112, 80)
neck0 = node(V(0, 4, 738), 40, 36)
neck1 = node(V(0, 6, 790), 34, 32)
chain('legtop', pelvis, waist)
chain('torso', waist, hem, belly, chest)
chain('neck', chest, neck0, neck1)
for sx in (1, -1):
    s0 = V(sx * 98, 4, 718)
    d = Vector((sx * math.cos(ARM_DOWN), 0, -math.sin(ARM_DOWN)))
    sh = node(s0, 42, 42)
    cuff = node(s0 + d * 90 * S, 42, 40)      # end of the short sleeve
    arm = node(s0 + d * 97 * S, 32, 31)       # bare arm right after the cuff
    el = node(s0 + d * 160 * S, 29, 28)
    wr = node(s0 + d * 268 * S, 24, 19)
    hd = node(s0 + d * 312 * S, 34, 15)
    tip = node(s0 + d * 352 * S, 30, 12)
    th0 = node(s0 + d * 282 * S + V(0, -16, 0), 11, 11)   # thumb
    th1 = node(s0 + d * 310 * S + V(0, -30, 0), 9, 9)
    chain('hand', wr, th0, th1)
    chain('sleeve', chest, sh, cuff)
    chain('arm', cuff, arm, el, wr)
    chain('hand', wr, hd, tip)
    hip = node(V(sx * 54, 0, 392), 54, 54)
    kn = node(V(sx * 56, 0, 225), 50, 50)
    an = node(V(sx * 58, 6, 62), 48, 48)
    chain('leg', pelvis, hip, kn, an)

me = bpy.data.meshes.new('body'); me.from_pydata([tuple(p) for p in nodes], edges, [])
body = bpy.data.objects.new('matos', me); sc.collection.objects.link(body)
sk = body.modifiers.new('skin', 'SKIN'); sk.branch_smoothing = 0.5; sk.use_smooth_shade = True
for i, r in enumerate(radius): me.skin_vertices[0].data[i].radius = r
me.skin_vertices[0].data[pelvis].use_root = True
body.modifiers.new('sub', 'SUBSURF').levels = 2
apply_all(body)

# material per face: nearest skeleton segment decides the part
for m in ('skin', 'shirt', 'tee', 'pants', 'shoe'): body.data.materials.append(M[m])
MI = {n: i for i, n in enumerate(('skin', 'shirt', 'tee', 'pants', 'shoe'))}
segs = [(nodes[a], nodes[b], t) for (a, b), t in zip(edges, seg)]
segr = [(radius[a][0], radius[b][0]) for (a, b) in edges]
def nearest(p):
    # distance relative to the local thickness, so the fat torso wins over a thin arm nearby
    best = None
    for (a, b, t), (ra, rb) in zip(segs, segr):
        ab = b - a; u = max(0.0, min(1.0, (p - a).dot(ab) / ab.length_squared))
        d = (a + ab * u - p).length / (ra + (rb - ra) * u)
        if best is None or d < best[0]: best = (d, t, u)
    return best[1], best[2]
for f in body.data.polygons:
    c = f.center; zpx = c.z / S; xpx = c.x / S
    part, u = nearest(c)
    if part in ('torso', 'legtop') and zpx < 436:
        name = 'pants'
    elif part in ('torso', 'sleeve'):
        name = 'shirt'
        if part == 'torso' and f.normal.y < -0.35 and abs(xpx) < 50 + (640 - zpx) * 0.05 and zpx > 445: name = 'tee'
    elif part == 'neck':
        name = 'tee' if zpx < 745 and f.normal.y < 0.2 else 'skin'
    elif part in ('leg', 'legtop'):
        name = 'pants'
    else:
        name = 'skin'
    f.material_index = MI[name]

# shoes: separate rounded blocks with a flat sole
for sx in (1, -1):
    sh = ellipsoid('shoe', V(sx * 60, -24, 46), (54 * S, 94 * S, 44 * S), 'shoe')
    for v in sh.data.vertices:
        if v.co.z < -26 * S: v.co.z = -26 * S + (v.co.z + 26 * S) * 0.15

# shirt collar + pocket
bpy.ops.mesh.primitive_torus_add(major_radius=48 * S, minor_radius=11 * S, location=V(0, 2, 742), major_segments=32, minor_segments=8)
col = bpy.context.object; col.name = 'collar'; col.scale = (1.15, 1.0, 0.7)
activate(col); bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
for v in col.data.vertices:
    if v.co.y < -30 * S and abs(v.co.x) < 20 * S: v.co.y += 18 * S  # open at the front
col.data.materials.append(M['shirt'])
bpy.context.view_layer.update()
def body_point(xpx, zpx, out=0.0):
    ok, loc, nrm, _ = body.ray_cast(Vector((xpx * S, -0.5, zpx * S)), Vector((0, 1, 0)))
    return loc + nrm * out * S
pocket = ellipsoid('pocket', body_point(72, 640, 2), (30 * S, 5 * S, 30 * S), 'shirt', 16)
for v in pocket.data.vertices:  # square-ish
    v.co.x = max(-30 * S, min(30 * S, v.co.x * 1.4)); v.co.z = max(-30 * S, min(30 * S, v.co.z * 1.4))

# ---------- head ----------
HC = V(0, 0, 868)
bpy.ops.mesh.primitive_uv_sphere_add(segments=48, ring_count=32, radius=1, location=HC)
head = bpy.context.object; head.name = 'head'
for v in head.data.vertices:
    x, y, z = v.co
    w = 94 + (10 * max(0.0, -z - 0.1))       # wider jaw
    d = 84 - (8 * max(0.0, z))               # flatter back of the crown
    v.co = Vector((x * w * S, y * d * S, z * 106 * S))
for p in head.data.polygons: p.use_smooth = True
head.data.materials.append(M['skin'])
bpy.context.view_layer.update()

def face_point(xpx, zpx, out=0.0):
    """Point on the front of the head at drawing (x, z), pushed out by `out` px."""
    o = Vector((xpx * S, -0.5, zpx * S)) - head.location
    ok, loc, nrm, _ = head.ray_cast(o, Vector((0, 1, 0)))
    return head.location + loc + nrm * out * S, nrm

for sx in (1, -1):
    e = ellipsoid('ear', V(sx * 90, 4, 868), (12 * S, 16 * S, 26 * S), 'skin', 16)
    e.rotation_euler = (0, 0, sx * 0.5)
nose_p, _ = face_point(0, 852, 6)
ellipsoid('nose', nose_p, (15 * S, 12 * S, 15 * S), 'skin', 16)
for sx in (1, -1):
    p, n = face_point(sx * 38, 880, 1)
    ellipsoid('eye', p, (7 * S, 3 * S, 8 * S), 'dark', 12)
    p, n = face_point(sx * 38, 912, 2)
    b = ellipsoid('brow', p, (20 * S, 3 * S, 4 * S), 'brow', 12); b.rotation_euler = (0, sx * 0.12, 0)

# mouth: a smile arc
pts = []
for i in range(9):
    t = i / 8; x = -26 + 52 * t; z = 820 - 9 * math.sin(math.pi * t)
    pts.append(face_point(x, z, 7)[0])
cu = bpy.data.curves.new('mouth', 'CURVE'); cu.dimensions = '3D'; cu.bevel_depth = 2.5 * S; cu.bevel_resolution = 2
sp = cu.splines.new('POLY'); sp.points.add(len(pts) - 1)
for i, p in enumerate(pts): sp.points[i].co = (*p, 1)
mo = bpy.data.objects.new('mouth', cu); sc.collection.objects.link(mo); mo.data.materials.append(M['dark'])

# beard: a thin shell over the lower face
bm = bmesh.new(); bm.from_mesh(head.data)
drop = [f for f in bm.faces
        if not (f.calc_center_median().z / (106 * S) < -0.18 and f.calc_center_median().y / (84 * S) < 0.15)]
bmesh.ops.delete(bm, geom=drop, context='FACES')
bm.normal_update()
for v in bm.verts: v.co += v.normal * 2.5 * S
bd = bpy.data.meshes.new('beard'); bm.to_mesh(bd); bm.free()
beard = bpy.data.objects.new('beard', bd); sc.collection.objects.link(beard); beard.location = head.location
beard.data.materials.append(M['beard'])
for p in beard.data.polygons: p.use_smooth = True
sol = beard.modifiers.new('sol', 'SOLIDIFY'); sol.thickness = 1.5 * S

# glasses: two rounded rectangles + bridge + temples
def rect_frame(cx, cz, w, h):
    pts = []
    for i in range(24):
        a = 2 * math.pi * i / 24
        x = cx + (w / 2) * max(-1, min(1, 1.35 * math.cos(a)))
        z = cz + (h / 2) * max(-1, min(1, 1.35 * math.sin(a)))
        pts.append(face_point(x, z, 9)[0])
    return pts
cu = bpy.data.curves.new('glasses', 'CURVE'); cu.dimensions = '3D'; cu.bevel_depth = 3.2 * S; cu.bevel_resolution = 2
for sx in (1, -1):
    pts = rect_frame(sx * 41, 880, 62, 40)
    sp = cu.splines.new('POLY'); sp.points.add(len(pts) - 1); sp.use_cyclic_u = True
    for i, p in enumerate(pts): sp.points[i].co = (*p, 1)
    a = face_point(sx * 72, 892, 9)[0]; b = V(sx * 90, 10, 878)
    sp = cu.splines.new('POLY'); sp.points.add(1); sp.points[0].co = (*a, 1); sp.points[1].co = (*b, 1)
bp = [face_point(x, 888, 10)[0] for x in (-10, 0, 10)]
sp = cu.splines.new('POLY'); sp.points.add(2)
for i, p in enumerate(bp): sp.points[i].co = (*p, 1)
gl = bpy.data.objects.new('glasses', cu); sc.collection.objects.link(gl); gl.data.materials.append(M['dark'])

# T-shirt text "OUT TRIP" pressed onto the belly
for line, z in (('OUT', 600), ('TRIP', 548)):
    bpy.ops.object.text_add(location=V(0, -140, z))
    t = bpy.context.object; t.data.body = line; t.data.align_x = 'CENTER'; t.data.align_y = 'CENTER'
    t.data.size = 44 * S; t.data.extrude = 1.0 * S; t.rotation_euler = (math.pi / 2, 0, 0)
    bpy.ops.object.convert(target='MESH')
    t = bpy.context.object; t.data.materials.clear(); t.data.materials.append(M['text'])
    rm = t.modifiers.new('rm', 'REMESH'); rm.mode = 'SHARP'; rm.octree_depth = 7; rm.use_remove_disconnected = False
    sw = t.modifiers.new('sw', 'SHRINKWRAP'); sw.target = body; sw.wrap_method = 'NEAREST_SURFACEPOINT'; sw.offset = 1.2 * S

import runpy; runpy.run_path(r'C:/Users/cfir/AppData/Local/Temp/claude/s/498209229900/scratchpad/blender/dbg.py') if os.environ.get('DBG') else None
# ---------- finish: convert curves, apply, join ----------
for o in list(sc.objects):
    if o.type == 'CURVE':
        activate(o); bpy.ops.object.convert(target='MESH')
for o in list(sc.objects):
    if o.type == 'MESH' and o.modifiers: apply_all(o)
parts = [o for o in sc.objects if o.type == 'MESH']
activate(body)
for o in parts: o.select_set(True)
bpy.ops.object.join()
ch = bpy.context.object; ch.name = 'matos'
activate(ch); bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
zmin = min(v.co.z for v in ch.data.vertices)
for v in ch.data.vertices: v.co.z -= zmin   # pivot at the feet

# UVs: cube projection so the plaid lines run straight
activate(ch); bpy.ops.object.mode_set(mode='EDIT'); bpy.ops.mesh.select_all(action='SELECT')
bpy.ops.uv.cube_project(cube_size=0.23)
bpy.ops.object.mode_set(mode='OBJECT')

bpy.ops.wm.save_as_mainfile(filepath=os.path.join(OUT, 'matos_v2.blend'))
zmax = max(v.co.z for v in ch.data.vertices)
print('BUILD done verts', len(ch.data.vertices), 'tris', sum(len(p.vertices) - 2 for p in ch.data.polygons), 'height', round(zmax, 3))
