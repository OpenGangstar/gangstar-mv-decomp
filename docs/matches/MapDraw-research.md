# Map::draw research

Update 2026-12-25: matched in `tu-map` (`src/game/hud/Map.cpp`), 432 bytes, round 29, 4 attempts in that visit (10 in total).

What made it match:

- The three vectors for `buildTextureTransform` are written in place in the call. GCC evaluates the arguments of a constructor from the
  last to the first, so `vector2d<float>(centerX * (1 - zoom), centerY * (1 - zoom))` computes Y before X. This also explains the operand
  order that r21-d19 could not explain. The first half of the function matched with this change alone.
- A constructor call leaves a label that ends the basic block, and values are only moved to their use inside one block. `size` is built
  by a constructor from the plain differences, so both differences come first. Both `abs()` results are named locals, so they come before
  `x` and `y` are loaded.
- `destination` is default constructed and filled member by member. A rectangle constructor converts all four values before it stores them.
- In the constructor of `Map`, the source rectangle is built with four values. The form with position and size changes the store order.

Attempts of round 29: in-place vectors with a rectangle constructor for `destination` (444 / 432); named size with `abs()` inside
`getSize()` (432 / 432, 26 differing); `abs()` in the argument list (66 differing); the matched form (0 differing).

The older history follows.

- Symbol: `_ZN3Map4drawEv`, 0x2bb068, 432 B.
- The closest form then had 64 diff lines. Results are from the standalone probe; no unit was created.

What the function does:
- Builds the texture matrix with `buildTextureTransform<float>(rotation, centre, centre*(1-zoom), (zoom,zoom))`.
- Sets the material's matrix (+80) and texture (+82) parameters, then calls `setMaterial` with the technique, or 255 when there is no material.
- Scales the destination rectangle by `GetScreenScaleFactors`. When y == 0 it stores `Map::s_iPadOffSet` and shifts x back.
- Draws through IVideoDriver slot 13 with four white SColors.

Notes:
- `CMatrix4<float>` needs the trailing `definitelyIdentityMatrix` bool (68 B). This gives retail's 156 B frame.
- The SColors must be built with a 4-argument constructor so the 16 byte stores unroll.
- The glitch template callees are declared with their mangled names via extern "C", as legacy-c does.

Remaining differences, all register allocation or scheduling:
- Retail reads `m_rotation` early and keeps it in fp.
- Retail computes translate.Y = `fmul(1-zoom, centerY)` before X = `fmul(centerX, 1-zoom)`.
- Retail loads x/y later.

Six forms tried:
1. member vs call-argument temporaries
2. a rotation local
3. an Application local
4. x/y/right/bottom locals
5. three translate spellings
6. the matrix-size and colour fixes

## Analysis without a new form (r21-d19)

The saved form was recompiled unchanged: 432/432 bytes, 248 differ. No complete proposal; the points below come from its dumps.

- In the `optimized` dump every inlined constructor leaves a label behind (`<L6>`, `<L8>` to `<L12>`) that is not merged away. It ends the
  basic block. Temporaries are only moved to their use (TER) inside one block, so the place of the constructor calls decides
  what is computed early.
- Retail loads `m_rotation` together with the centre and keeps it in fp. The load must stand in the block before the end of the centre's
  constructor. That fits a call with all arguments written in place: `f(m_rotation, vector2d(m_centerX, m_centerY), ..., vector2d(m_zoom, m_zoom))`.
  In the saved form `center` is a local, and the rotation is read in the next block.
- Retail computes both absolute differences (width, height) before it loads `m_x` and `m_y`. In the saved form they are moved into the two
  additions. They stay early if they are in an earlier block, for example a `dimension2d<int>` built by its constructor in an inlined
  `m_source.getSize()`, followed by `rect<int>(vector2d<int>(m_x, m_y), size)`.
- Not explained: `(1 - zoom) * centerY` is computed before `centerX * (1 - zoom)`, with the operands the other way round. The product
  for Y is kept in sl across the second call, so both products exist before the first store.

Confidence of the first three points: medium for each, low for the function because of the last one.

Free recheck 2026-12-25 (not counted): `MapDraw.cpp` in today's `tu-map`: 432/432, 248 differing bytes.
