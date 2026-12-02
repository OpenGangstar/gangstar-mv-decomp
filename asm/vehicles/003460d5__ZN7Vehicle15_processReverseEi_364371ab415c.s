/* _ZN7Vehicle15_processReverseEi
 * Vehicle::_processReverse(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57250
 * Address: 0x003460d5  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57250
 * Status: analysis listing
 */

003460d4 <_ZN7Vehicle15_processReverseEi>:
  3460d4:	b570      	push	{r4, r5, r6, lr}
  3460d6:	2390      	movs	r3, #144
  3460d8:	1c05      	adds	r5, r0, #0
  3460da:	58c0      	ldr	r0, [r0, r3]
  3460dc:	2380      	movs	r3, #128
  3460de:	061b      	lsls	r3, r3, #24
  3460e0:	18c0      	adds	r0, r0, r3
  3460e2:	23c8      	movs	r3, #200
  3460e4:	005b      	lsls	r3, r3, #1
  3460e6:	58e9      	ldr	r1, [r5, r3]
  3460e8:	f739 e850 	blx	27f18c <_stack+0x1ff18c>
  3460ec:	24d6      	movs	r4, #214
  3460ee:	0064      	lsls	r4, r4, #1
  3460f0:	5128      	str	r0, [r5, r4]
  3460f2:	bd70      	pop	{r4, r5, r6, pc}
