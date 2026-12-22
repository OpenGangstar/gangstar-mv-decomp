# GetModulationValue (_ZL18GetModulationValueiiiPA16_KiS1_PiS2_, 0x4c4728, 284 B), code matches; blocked by the tool

Source: `PVRTDecompressGetModulationValue.cpp`. This would be a GOT unit with
the extra flag `-fno-data-sections`. That flag puts both static tables in
one `.rodata` block and addresses RepVals1 as RepVals0 + 16, as retail
does.

`tryunit --measure` result: obj_size=284, retail_size=284,
non_reloc_diff=0. The local opcode diff is 0 lines.

The full check fails:
`MISMATCH (ValueError): generic GOT: .rodata: retail span overlaps a named symbol`.

suggest's `local_rodata` entry is `.rodata` at 0x5d829c, 32 bytes. That span
holds the two function-local constant tables:
- `_ZZL18GetModulationValueiiiPA16_KiS1_PiS2_E8RepVals0` (+0, 16 B);
- `_ZZL18GetModulationValueiiiPA16_KiS1_PiS2_E8RepVals1` (+16, 16 B).

got_generic's `LOCAL_CONSTANT` pattern (`_ZZ\w+E\w+\.\d+`) only accepts
names with a `.N` suffix. These retail names have none, because the tables
are statics of a file-local static function. This needs infra-got support
for unsuffixed `_ZZ...E<name>` rodata objects.
