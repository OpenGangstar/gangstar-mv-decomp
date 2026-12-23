# PhysicAttributes::LoadArrays research

Inactive source for `_ZN16PhysicAttributes10LoadArraysEPKc` (0x2a7f38, 1720 bytes). No credit.
Uses the class views of PhysicAttributes.cpp.

Measured diff of the kept source: every instruction agrees except the address of the static
read buffer. Retail loads the unit's `.bss` anchor (0x9ed968) and adds 36; this source loads
the anchor and adds nothing. One instruction, one padding halfword and the literal differ.

## Attempts (1)

1. **Kept:** four neighbour tables per mesh buffer, `static_cast<unsigned short>(count / 3)`
   triangle counts, overlap lists, packed heightmap, two node cost tables made in a loop.

## Why it is open

The retail `.bss` of the unit starts with `glitch::ps::vHalf` (12 bytes) and the three
`gameloft::ai` transition tables (24 bytes), all with dynamic initialisation, followed by
`sPhysicalAttributeBuffer` (0x9ed98c, 737280 bytes), `numContacts` (0xaa198c) and the statics
of FillPointsFromZone (0xaa1990). The 36 bytes in front of the buffer therefore need those
header statics in the source. They bring the unit's static initializer (0x2a5a54, 156 bytes)
into the object, and that initializer also constructs `s_destructibleInfos` and a second
global with registered destructors, so both globals would have to be defined here.

## Next step

Decide whether the static initializer may be declared for this unit (`static_initializer`,
`local_data`, `-fno-data-sections`; tu-mission-condition-stay-within has the same header
statics). The body itself needs no further form.
