# EnvZone::Activate, EnvZoneMgr::Update and EnvZone::Load (nonmatching)

`EnvZoneUnmatched.patch` applies to `src/game/world/EnvZone.cpp` (`git apply`) and adds the three
functions to the unit `tu-env-zone` on one shared class view. The 25 selected functions other than
the static initializer keep their bytes with it; the initializer was not compared. It replaces the separate sources of Activate and Load kept here before, and the
source of Update that was only in an old worker tree. Object-level comparison, nothing linked:

| Function | Address | Size (ours / retail) | Differing bytes outside relocations | Forms compiled |
| --- | --- | --- | --- | --- |
| `EnvZone::Load` | 0x321360 | 300 / 300 | 2 | 10 (8 by the first worker, 2 by r8-small) |
| `EnvZone::Activate` | 0x320fa4 | 228 / 228 | 14 | 10 (8 and 2) |
| `EnvZoneMgr::Update` | 0x321110 | 592 / 592 | 102 (best form: 588 bytes, 48) | 6 (4 and 2) |

All three are at or past the limit of six forms. The earlier notes on Load and Activate did not
say how many forms had been measured; the number was found in the old session logs after r8-small
had compiled its two forms of each.

## Load

Only the order of three stores in the branch that turns opaque black into white differs. Retail
writes offsets +2, +1, +3, +0 of the colour, the patch writes +0, +1, +3, +2. The colours read from
the record are stored as a, r, g, b, which `SColor::set` in the patch reproduces, so the white
branch must go through another function than those three.

What solved the rest:

- `SColor` is four bytes without a union, copied and compared through one `unsigned int`. The black
  constant then stays in memory.
- `set` takes `unsigned char` parameters. That gives `ldrb` for the first colour, whose offsets are
  too large for an immediate, and `ldr` for the others and for alpha.
- The two corners are built as separate vectors before either is stored.
- The colours are one array member.

Next idea: write the white branch with the stores in the order b, g, r, a or a, b, g, r, for example
through a second setter or an assignment from four separate components.

## Activate

Only the registers in the player block differ: retail loads `Player::s_player` into r2 and builds the
offset 1416 in r3. An inline `isDriving()` on Player instead of a local pointer gives retail's
registers there (first form of r8-small), but with the plain `if (checkPlayer && ...)` the block
stays in line and the sound is held in another register (85 bytes). `__builtin_expect(checkPlayer, 0)`
moves the block out of line and swaps the two registers again.

Next idea: the plain condition with another reason for the block to be cold.

## Update

- The loop over the zones needs `zones.begin()` and `zones.end()` with `it != zones.end()`; this
  gives retail's compare order, which swapping the operands of plain pointers did not.
- `!isNight && ... || isNight && ...` needs a non-const `isNight`.
- What is left is the override block. Retail loads `gTopColor` and `gBottomColor` before it stores
  either, and both paths load the offset of `gMiddleColor` themselves before they join. Two named
  copies (the patch) give the load order for one of them only and enlarge the frame by 8 bytes.
  Assigning the middle colour in both arms without them makes the arms swap places (612 bytes).
