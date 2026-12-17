# Character build settings

Built with `art_src/tools/make_lowpoly.py` (Blender 5.3, run in background):

```
blender --background --factory-startup --python art_src/tools/make_lowpoly.py -- Assets/characters/animation/<id>/<id>-ready.glb art_src/characters/<id> <id>
```

| id | WEIGHTS | ARM_ANGLE | Why |
|---|---|---|---|
| matos | auto (default) | 40 (default) | Original weights leave the sleeve behind and the arm comes out under it |
| poti | auto (default) | 40 (default) | Same as matos |
| tziki | transfer | 40 (default) | Long jacket: auto weights pull the jacket sides out toward the arms |

Set the options as environment variables, e.g. `WEIGHTS=transfer`.
