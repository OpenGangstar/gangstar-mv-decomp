/* _ZN9Character12allowCatchupEv
 * Character::allowCatchup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62672
 * Address: 0x0030c8d9  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62672
 * Status: analysis listing
 */

0030c8d8 <_ZN9Character12allowCatchupEv>:
  30c8d8:	4a03      	ldr	r2, [pc, #12]	(30c8e8 <_ZN9Character12allowCatchupEv+0x10>)
  30c8da:	2380      	movs	r3, #128
  30c8dc:	005b      	lsls	r3, r3, #1
  30c8de:	5881      	ldr	r1, [r0, r2]
  30c8e0:	430b      	orrs	r3, r1
  30c8e2:	5083      	str	r3, [r0, r2]
  30c8e4:	4770      	bx	lr
  30c8e6:	46c0      	nop			(mov r8, r8)
  30c8e8:	00000584 	.word	0x00000584
