/* _ZN11Persistence11BlockStringD1Ev
 * Persistence::BlockString::~BlockString()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55080
 * Address: 0x002ca8d5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55080
 * Status: analysis listing
 */

002ca8d4 <_ZN11Persistence11BlockStringD1Ev>:
  2ca8d4:	b570      	push	{r4, r5, r6, lr}
  2ca8d6:	4c08      	ldr	r4, [pc, #32]	(2ca8f8 <_ZN11Persistence11BlockStringD1Ev+0x24>)
  2ca8d8:	4b08      	ldr	r3, [pc, #32]	(2ca8fc <_ZN11Persistence11BlockStringD1Ev+0x28>)
  2ca8da:	1c05      	adds	r5, r0, #0
  2ca8dc:	447c      	add	r4, pc
  2ca8de:	58e3      	ldr	r3, [r4, r3]
  2ca8e0:	3308      	adds	r3, #8
  2ca8e2:	6003      	str	r3, [r0, #0]
  2ca8e4:	6900      	ldr	r0, [r0, #16]
  2ca8e6:	f7b6 fd9d 	bl	281424 <_ZdlPv>
  2ca8ea:	4b05      	ldr	r3, [pc, #20]	(2ca900 <_ZN11Persistence11BlockStringD1Ev+0x2c>)
  2ca8ec:	1c28      	adds	r0, r5, #0
  2ca8ee:	58e3      	ldr	r3, [r4, r3]
  2ca8f0:	3308      	adds	r3, #8
  2ca8f2:	602b      	str	r3, [r5, #0]
  2ca8f4:	bd70      	pop	{r4, r5, r6, pc}
  2ca8f6:	46c0      	nop			(mov r8, r8)
  2ca8f8:	003a92a8 	.word	0x003a92a8
  2ca8fc:	000008a8 	.word	0x000008a8
  2ca900:	00002d38 	.word	0x00002d38
