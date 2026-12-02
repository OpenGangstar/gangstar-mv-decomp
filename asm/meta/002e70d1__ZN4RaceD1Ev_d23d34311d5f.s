/* _ZN4RaceD1Ev
 * Race::~Race()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66371
 * Address: 0x002e70d1  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Race
 * Source file candidate: Race.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66371
 * Status: analysis listing
 */

002e70d0 <_ZN4RaceD1Ev>:
  2e70d0:	4b03      	ldr	r3, [pc, #12]	(2e70e0 <_ZN4RaceD1Ev+0x10>)
  2e70d2:	4a04      	ldr	r2, [pc, #16]	(2e70e4 <_ZN4RaceD1Ev+0x14>)
  2e70d4:	447b      	add	r3, pc
  2e70d6:	589a      	ldr	r2, [r3, r2]
  2e70d8:	3208      	adds	r2, #8
  2e70da:	6002      	str	r2, [r0, #0]
  2e70dc:	4770      	bx	lr
  2e70de:	46c0      	nop			(mov r8, r8)
  2e70e0:	0038cab0 	.word	0x0038cab0
  2e70e4:	00002654 	.word	0x00002654
