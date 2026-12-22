# ArmorBar::update (0x2b92ac, 120 B): nonmatching, merged blocks

[ArmorBarUpdate.cpp](ArmorBarUpdate.cpp) is 112 B. Retail keeps two separate
`flags &= ~1` blocks: one for a null `Player::s_player`, addressed through r0,
and one for the failed armor/mode test, addressed through r4. Each block
branches to the shared `Gauge::update` call. Our GCC merges the two blocks
(cross-jumping). The multiply operand order `armor * range` was also
corrected. Two forms were tried.
