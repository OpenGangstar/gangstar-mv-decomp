# Map::setMap(Map::eMapType) (0x2bb218, 400 bytes) - nonmatching

Source: `MapSetMap.cpp`, compiled in unit `tu-map`. The size is 400 against 400. Everything matches
except the register choice inside the magnification filter setter (0x8c to 0xb8): retail keeps the
updated sampler word (+60) in r2 and puts the constant 0x400000 in r0, ours leaves the result in the
constant's register, r1.

Confirmed from the retail assembly: map 1 loads `./prison_map.bmp`, any other value loads
`./minimap_map.bmp` and sets both texture filters to 2; the dirty bits are 0x10, 0x20 and 0x40
at +68.

Attempts (worker r4-ui, 4):

1. Bitfields for the filters, with the texture reloaded for each call: 392 bytes, byte accesses.
2. Shifts and masks on one word through a local texture pointer: the difference above.
3. The sampler word held in a local inside the setter: same bytes as 2.
4. The test for a zero filter moved after the block instead of nested in it: same bytes as 2. This is
   the source in the folder.

Next idea: find the original glitch ITexture filter setter in another function that inlines it.
