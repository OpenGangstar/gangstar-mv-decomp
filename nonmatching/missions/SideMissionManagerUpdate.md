# SideMissionManager::update(unsigned int) (0x2e44b8, 308 B) - blocked (tool)

miami_got_generic_v1 candidate, with `-fstack-protector`. With `--measure` it matches: obj_size 308,
non_reloc_diff 0. Case 1 falls through into case 2, as in retail.

The full check fails with
`MISMATCH (ValueError): generic GOT: relocation outside selected code or not canonical REL`.

The switch compiles to a 7-entry PC-relative jump table, `.rodata._ZN18SideMissionManager6updateEj`.
Retail has it at 0x5bb960. Its entries are `R_ARM_REL32` relocations against the function's own
`.text` section. got_generic needs to accept a local_rodata jump table whose REL32 entries
resolve into the selected function.
