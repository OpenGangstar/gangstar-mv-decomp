# WantedLevelManager::incrementMayhemPoints (0x2c9fa0, 208 bytes)

Status: nonmatching (value-range folding). Source is in WantedLevelMayhem.cpp.

Best result: 212 bytes against retail's 208. Every call and field matches.
The tail stores match the retail order (timer, then points).

The main difference is in the clamp-to-500 path. Retail sets `level = 5`,
then still compares it with the old level (`cmp r0,r6`) in a block it shares
with the `points / 100` path. GCC knows `oldLevel <= 4` from the early-return
test, so it folds `5 != oldLevel` and duplicates the tail.

A minor difference: retail builds the constant 499 from the zero
`disabled` byte (`adds r3,#244; adds r3,#255`). GCC loads it from the
literal pool.

Forms tried:

1. clamp, then `if (points >= 100)`: 204 bytes, 108 bytes different
2. an explicit if/else chain: 212 bytes, 102 bytes different

The retail CFG suggests the old level is not range-limited at the compare,
for example because it is read from a different expression.
