# Map::draw (nonmatching)

- Symbol: `_ZN3Map4drawEv`, 0x2bb068, 432 B.
- Source: `MapDraw.cpp`, the closest form (64 diff lines). Results are from the standalone probe; no unit was created.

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
