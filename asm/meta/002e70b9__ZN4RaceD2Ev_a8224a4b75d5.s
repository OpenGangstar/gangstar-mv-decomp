/* _ZN4RaceD2Ev
 * Race::~Race()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69951
 * Address: 0x002e70b9  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Race
 * Source file candidate: Race.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69951
 * Status: analysis listing
 */

002e70b8 <_ZN4RaceD2Ev>:
  2e70b8:	4b03      	ldr	r3, [pc, #12]	(2e70c8 <_ZN4RaceD2Ev+0x10>)
  2e70ba:	4a04      	ldr	r2, [pc, #16]	(2e70cc <_ZN4RaceD2Ev+0x14>)
  2e70bc:	447b      	add	r3, pc
  2e70be:	589a      	ldr	r2, [r3, r2]
  2e70c0:	3208      	adds	r2, #8
  2e70c2:	6002      	str	r2, [r0, #0]
  2e70c4:	4770      	bx	lr
  2e70c6:	46c0      	nop			(mov r8, r8)
  2e70c8:	0038cac8 	.word	0x0038cac8
  2e70cc:	00002654 	.word	0x00002654
