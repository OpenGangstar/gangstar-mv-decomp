# TaxiSideMission::dropOff (0x2e4874, 224 bytes)

Status: near match. Source is in TaxiSideMissionDropOff.cpp.

Best result: right size, every relocation matches, 3 non-relocation bytes
different. All in the last two instructions of the `isBusy()` block at the
end of the function:

- retail: `cmp r0,#0; bne <return false>; b <mobilize>`
- ours:   `cmp r0,#0; beq <mobilize>; b <return false>`

The function-wide block order only matched once
`__builtin_expect(npc->stateFlags & 0x2000000, 0)` was used (this follows
RECIPE). Without it, 76 bytes differ.

Tried for the final branch sense, all with the same 3 bytes:

- `&&` with `isBusy()`
- a nested if
- `__builtin_expect(isBusy(), 0)`

Earlier, before `__builtin_expect`: the negated condition with the mobilize
block in the then-branch, which gave the same 76 bytes.

Untried: an int return type for slot 268, and a single `result` variable.
