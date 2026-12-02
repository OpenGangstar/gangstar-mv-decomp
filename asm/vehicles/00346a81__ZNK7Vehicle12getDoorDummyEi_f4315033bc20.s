/* _ZNK7Vehicle12getDoorDummyEi
 * Vehicle::getDoorDummy(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54599
 * Address: 0x00346a81  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54599
 * Status: analysis listing
 */

00346a80 <_ZNK7Vehicle12getDoorDummyEi>:
  346a80:	2901      	cmp	r1, #1
  346a82:	d007      	beq.n	346a94 <_ZNK7Vehicle12getDoorDummyEi+0x14>
  346a84:	2300      	movs	r3, #0
  346a86:	2902      	cmp	r1, #2
  346a88:	d102      	bne.n	346a90 <_ZNK7Vehicle12getDoorDummyEi+0x10>
  346a8a:	23aa      	movs	r3, #170
  346a8c:	005b      	lsls	r3, r3, #1
  346a8e:	58c3      	ldr	r3, [r0, r3]
  346a90:	1c18      	adds	r0, r3, #0
  346a92:	4770      	bx	lr
  346a94:	23a8      	movs	r3, #168
  346a96:	005b      	lsls	r3, r3, #1
  346a98:	58c3      	ldr	r3, [r0, r3]
  346a9a:	e7f9      	b.n	346a90 <_ZNK7Vehicle12getDoorDummyEi+0x10>
