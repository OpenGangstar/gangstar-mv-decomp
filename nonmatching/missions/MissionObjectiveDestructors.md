# MissionObjective D1 (0x2bb74c, 44 B) and D0 (0x2bb90c, 48 B) - blocked (tool)

The candidate is a weak inline destructor, emitted through `__attribute__((used))`. The D2 is
listed in `discarded_definitions` (got-tools-v3). With `--measure`, both match:
D1 44/44 and D0 48/48, non_reloc_diff 0.

The vtable offsets set the slot counts: base0 has 16 slots plus 2 destructor slots, base1 has a
virtual destructor plus 3 slots, and base2 has 1 slot.

`got_generic suggest` fails with:
`_ZN16MissionObjectiveD1Ev: expected its own function section (selected symbols must tile their section from offset 0)`.

GCC emits the ARM-mode this-adjusting thunks `_ZThn4_N16MissionObjectiveD1Ev` and `...D0Ev`
(20 B each, WEAK) at offset 0 of the D1 and D0 sections. Retail places them the same way:
0x2bb738 is directly before D1 and 0x2bb8f8 is directly before D0.

The tool needs to accept a leading ARM thunk, as an extra definition or a selected ARM symbol, in
the same section. Dropping base1's virtual destructor would remove the thunks and give the same
D1/D0 bytes, but that misstates the retail ABI, so it was not used.
