extends SceneTree
## Cut a walk sheet (frames in a grid, facing right) into aligned frames.
## Run: Godot_console --headless --script art_src/tools/slice_walk_sheet.gd -- <sheet.png> <out_dir> <cols> <rows> [prefix=walk] [anchor=head|feet] [scale=1.0]
## Each frame is lined up on a common canvas, feet on the same baseline, so it plays in place.
## anchor=head keeps the head centre still (walking); anchor=feet keeps the feet still (dancing).
## scale < 1 shrinks the frames (long animations would otherwise take a lot of memory). Faint reddish fringe pixels left by background removal are cleared.

const MARGIN := 12

func _initialize():
	var a := OS.get_cmdline_user_args()
	var sheet := Image.load_from_file(a[0])
	sheet.convert(Image.FORMAT_RGBA8)
	var out_dir: String = a[1]
	var cols := int(a[2]); var rows := int(a[3])
	var prefix: String = a[4] if a.size() > 4 else "walk"
	var anchor: String = a[5] if a.size() > 5 else "head"
	var scale: float = float(a[6]) if a.size() > 6 else 1.0
	var W := sheet.get_width(); var H := sheet.get_height()
	DirAccess.make_dir_recursive_absolute(out_dir)

	# clear faint reddish fringe
	for y in H:
		for x in W:
			var c := sheet.get_pixel(x, y)
			if c.a > 0.0 and c.a < 0.6 and c.r > c.g + 0.25:
				sheet.set_pixel(x, y, Color(0, 0, 0, 0))

	# row boundaries: emptiest line near each nominal boundary
	var ys := [0]
	for r in range(1, rows):
		var nominal := r * H / rows
		var best := nominal; var best_n := 1 << 30
		for y in range(nominal - H / rows / 4, nominal + H / rows / 4):
			var n := 0
			for x in range(0, W, 2):
				if sheet.get_pixel(x, y).a > 0.5: n += 1
			if n < best_n: best_n = n; best = y
		ys.append(best)
	ys.append(H)

	var frames := []
	for r in rows:
		for c in cols:
			var cell := Rect2i(c * W / cols, ys[r], W / cols, ys[r + 1] - ys[r])
			var img := sheet.get_region(cell)
			# solid bbox (ignores stray faint pixels)
			var minx := 1 << 30; var maxx := -1; var miny := 1 << 30; var maxy := -1
			for y in img.get_height():
				for x in img.get_width():
					if img.get_pixel(x, y).a > 0.5:
						minx = min(minx, x); maxx = max(maxx, x); miny = min(miny, y); maxy = max(maxy, y)
			# anchor x: mean x of solid pixels in the top 15% (head) or bottom 8% (feet) of the figure
			var y0 := miny; var y1 := miny + int((maxy - miny) * 0.15)
			if anchor == "feet":
				y0 = maxy - int((maxy - miny) * 0.08); y1 = maxy + 1
			var sx := 0.0; var n := 0
			for y in range(y0, y1):
				for x in range(minx, maxx + 1):
					if img.get_pixel(x, y).a > 0.5: sx += x; n += 1
			frames.append({"img": img, "bbox": Rect2i(minx, miny, maxx - minx + 1, maxy - miny + 1), "head_x": sx / max(n, 1)})

	# common canvas
	var left := 0.0; var right := 0.0; var up := 0
	for f in frames:
		left = max(left, f.head_x - f.bbox.position.x)
		right = max(right, f.bbox.end.x - f.head_x)
		up = max(up, f.bbox.size.y)
	var half := int(ceil(max(left, right))) + MARGIN
	var cw := half * 2; var ch := up + MARGIN * 2
	for i in frames.size():
		var f = frames[i]
		var canvas := Image.create(cw, ch, false, Image.FORMAT_RGBA8)
		var src: Rect2i = f.bbox.grow(4).intersection(Rect2i(Vector2i.ZERO, f.img.get_size()))
		var dst := Vector2i(int(round(half - f.head_x)) + src.position.x, ch - MARGIN - f.bbox.end.y + src.position.y)
		canvas.blit_rect(f.img, src, dst)
		if scale != 1.0:
			canvas.resize(int(cw * scale), int(ch * scale), Image.INTERPOLATE_LANCZOS)
		canvas.save_png(out_dir.path_join("%s_%02d.png" % [prefix, i + 1]))
	print("SLICED ", frames.size(), " frames, canvas ", cw, "x", ch, " figure height ~", up, " baseline ", ch - MARGIN)
	quit()
