# Character::moveTo(vector3d) (0x31c45c, 184 B) - nonmatching

Source: `CharacterMoveTo.cpp`. Externals: turnToward, __aeabi_fsub/fmul/fadd/fcmpge/i2f.
Same size. Only the final vehicle-check block differs. Retail emits
`blx getVehicle; cmp r0,#0; beq turn; movs r0,#0; b ret`, and ours copies r0 to r3 and branches
the other way. Attempts (5): the original early-return order, an inverted distance test (fixed
the block order), `!(... && getVehicle())`, and an inline isDriving() helper. The last three gave
identical bytes.

## Round 21 diagnosis (r21-d1; the proposed form was not compiled)

**Attempts corrected: at least 14.** at least 5 by earlier workers. In round 21 r21-d1 compiled eight snippet bodies with the flag test, the call and the early return, and one port of the saved form to the unit (changed calls and member, compared with retail: 188 / 184 B). These count as attempts under the snippet rule.

The if-conversion pass hoists `r0 = 0` over the compare unless that block falls through into the next one, so the return block has to
follow the vehicle test directly. In snippets a written-out `flag && call()` test gives retail's `cmp; beq; movs r0, #0; b`, because jump
threading of its temporary moves the code after the test behind the return. `if (flag) return call() != 0; return false;` (the unit's non-const
`isDriving()`) and `!flag || !call()` do not. Second difference in the unit: retail passes `this + 0x520` to `turnToward`, which is
`reachableDestination`, not `destination` (+0x514). A form is proposed (medium confidence). It may repeat the first attempt, whose text is not saved.
Round 21 (attempts so far: at least 15, snippets included): a form with the written-out `(movementFlags & 0x400) && getVehicle()`
fixes the final block, but the block that returns true then follows it. 184 / 184 with 28 differing bytes; see
`CharacterTuNearMisses/README.md`.

## Round 24 diagnosis (r24-d1; only saved forms were rebuilt, no attempt added)

Attempts so far: at least 15, snippets included. The saved round 21 form was rebuilt: 28 differing bytes, block order only. The block with
`getVehicle()` has frequency 2299 (29 %) and the `Stop()` block 2071, and the more frequent one is placed first. With `hasFlag(0x400)`,
a comparison with a constant, the flag test has 13.7 % (read in three exact functions of the unit), the block gets 1086, and the
simulator gives retail's order. Proposed (high). Not compiled.
