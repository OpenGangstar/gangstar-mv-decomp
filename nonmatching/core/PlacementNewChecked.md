# operator new(unsigned, void*, unsigned) (_ZnwjPvj, 0x510908, 64 B), blocked

Source: `PlacementNewChecked.cpp`, a generic GOT unit (`placement-new-checked`).

The code matches. The local opcode diff is 0 (23 against 23
instructions), and the merged string section has retail's layout:
`s <= maxSize` sits at +0x38 after the file path. The flag reaches the
function through the GOT.

The full check fails:
`_ZZnwjPvjE14isIgnoreAssert: extra definition needs its own allocated section matching the retail type/mode`.
The function-local static of the inline function is a WEAK 1-byte object
in a COMDAT `.bss` (NOBITS) section. got-tools-v3.1 accepts only PROGBITS
sections for `extra_definitions`. The unit can be credited once the tool
accepts NOBITS extras (weak COMDAT statics of inline functions).
