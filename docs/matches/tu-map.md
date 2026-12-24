# tu-map: Map.cpp

TU unit for `Map.cpp` (file symbol 3416, Game/HUD/Elements), source `src/game/hud/Map.cpp`.

8 of 10 selectable functions, 640 bytes, all already verified on main. They come from
hud-map-clean, hud-map-instance and map-destructors, which were absorbed whole.

Matched later: `Map::setMap` (400 bytes) and `Map::draw` (432 bytes, see `MapDraw-research.md`). `_GLOBAL__I_` (28 bytes, `vHalf`) is matched.

Notes:

- The texture handle at +0 and the material at +76 are both `boost::intrusive_ptr`.
  Retail inlines the texture's release but calls the material's destructor. An explicit,
  inline specialization of `~intrusive_ptr<ITexture>` reproduces that.
- The source path string used by `getInstance` is a plain literal, as in WCH. It lands in
  the pooled `.rodata.str1.4`, at its retail address in CarBar.cpp's .rodata.
- Flags: the Vehicle.cpp TU set.

Verification: `tryunit tu-map` prints EXACT for all 8 symbols, rc=0 (got-tools v3.7.5).
