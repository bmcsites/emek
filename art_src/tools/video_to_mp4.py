# Convert a video to MP4 (H.264 + AAC) with Blender's built-in FFmpeg, same size and fps.
# Run: blender --background --factory-startup --python art_src/tools/video_to_mp4.py -- <in.ogg> <out.mp4>
# Env CRF: quality preset (HIGH, MEDIUM, ...). Default HIGH; intro2.mp4 was made with CRF=MEDIUM.
import bpy, sys, os
src, dst = sys.argv[sys.argv.index('--')+1:]
sc = bpy.context.scene
sc.view_settings.view_transform = 'Standard'; sc.view_settings.look = 'None'; sc.sequencer_colorspace_settings.name = 'sRGB'
clip = bpy.data.movieclips.load(src); W, H = clip.size; fps = clip.fps; n = clip.frame_duration
sc.render.fps = int(round(fps)); sc.render.fps_base = 1
sc.render.resolution_x, sc.render.resolution_y, sc.render.resolution_percentage = W, H, 100
se = sc.sequence_editor_create()
coll = se.strips if hasattr(se, 'strips') else se.sequences
m = coll.new_movie('v', src, 1, 1)
s = coll.new_sound('a', src, 2, 1)
sc.frame_start, sc.frame_end = 1, m.frame_final_end - 1
r = sc.render; r.use_sequencer = True; r.image_settings.media_type = 'VIDEO' if hasattr(r.image_settings, 'media_type') else None
r.image_settings.file_format = 'FFMPEG'
ff = r.ffmpeg; ff.format = 'MPEG4'; ff.codec = 'H264'; ff.constant_rate_factor = os.environ.get('CRF', 'HIGH'); ff.ffmpeg_preset = 'GOOD'
ff.gopsize = int(round(fps)) * 2
ff.audio_codec = 'AAC'; ff.audio_bitrate = 160; ff.audio_mixrate = 44100; ff.audio_channels = 'STEREO'
r.filepath = dst
print('CONVERT', W, H, fps, n, 'frames ->', sc.frame_end)
bpy.ops.render.render(animation=True)
print('CONVERT done', os.path.getsize(dst) if os.path.exists(dst) else 'missing')
