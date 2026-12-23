# Widgets::Statistics::OnEvent (0x35f04c, 424 bytes)

Status: nonmatching after 6 attempts of an earlier worker, which is the limit. The source below was **not compiled**.

All six forms (best 416 bytes) failed on one point: retail loads the three matrix fields before the event position.
`Widgets::About::OnEvent` and `Widgets::Achievements::OnEvent` in `src/game/ui/menus/MenuWidget.cpp` have the same
code and are exact there. They copy the matrix to a local, build `const gameswf::point input(x, y)` from two locals
and call `matrix.transform(&point, input)`.

Next step (needs one attempt beyond the limit): the body of `Achievements::OnEvent` in the `tu-menu-widget` unit with

- 36 in place of 70, and 35 in place of 69;
- `statisticCount + 4` in place of `count + 2`;
- `firstRow` in place of `page`, and the fields at +24 and +28 for `dragFrame` and `dragPage`.

The name test uses the same `scrollButtonName` ("btnScroll", 0x5c3f94).
