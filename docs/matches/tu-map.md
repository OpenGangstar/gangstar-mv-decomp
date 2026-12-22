# tu-map: Map.cpp

TU unit for `Map.cpp` (file symbol 3416, Game/HUD/Elements), source `src/game/hud/Map.cpp`.

8 of 10 selectable functions, 640 bytes, all already verified on main. They come from
hud-map-clean, hud-map-instance and map-destructors, which were absorbed whole.

Open: `Map::draw` (432 bytes, see `nonmatching/hud/MapDraw.md`) and `Map::setMap`
(400 bytes). `_GLOBAL__I_` (28 bytes) is not selectable.

Notes:

- The texture handle at +0 and the material at +76 are both `boost::intrusive_ptr`.
  Retail inlines the texture's release but calls the material's destructor. An explicit,
  inline specialization of `~intrusive_ptr<ITexture>` reproduces that.
- The source path string used by `getInstance` is merged into CarBar.cpp's .rodata in
  retail. It is a named array in its own section and a `merged_foreign` local_rodata row
  (got-tools v3.7.6 item A), uncredited.
- Flags: the Vehicle.cpp TU set.

## Verification status

Waiting for got-tools v3.7.6: v3.7.5 rejects the `merged_foreign` key. With the unreleased
v3.7.6 tools in a scratch tree, `tryunit tu-map` prints EXACT for all 8 symbols, rc=0, and
the v3.7.6 TU rules report no errors. Without `merged_foreign`, v3.7.5 verifies the same
8 EXACT.
