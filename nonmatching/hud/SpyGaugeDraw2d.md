# SpyGauge::draw2d (0x2beb40, 92 B): nonmatching, block order

[SpyGaugeDraw2d.cpp](SpyGaugeDraw2d.cpp) has the same size and instructions as
retail, but the blocks are ordered differently. Retail tests `Player::s_player`,
then `flags & 1` with `bmi` to the body, which comes after the shared `add sp;
pop` epilogue and ends with `b` back to it. Our GCC falls through into the body
and puts the epilogue last. Three forms gave identical bytes: a combined `&&`
test, an early `return`, and nested `if`s.
