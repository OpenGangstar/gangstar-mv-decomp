/* _ZN11Persistence8BlockIntD1Ev
 * Persistence::BlockInt::~BlockInt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55563
 * Address: 0x002ca841  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55563
 * Status: analysis listing
 */

002ca840 <_ZN11Persistence8BlockIntD1Ev>:
  2ca840:	4b03      	ldr	r3, [pc, #12]	(2ca850 <_ZN11Persistence8BlockIntD1Ev+0x10>)
  2ca842:	4a04      	ldr	r2, [pc, #16]	(2ca854 <_ZN11Persistence8BlockIntD1Ev+0x14>)
  2ca844:	447b      	add	r3, pc
  2ca846:	589a      	ldr	r2, [r3, r2]
  2ca848:	3208      	adds	r2, #8
  2ca84a:	6002      	str	r2, [r0, #0]
  2ca84c:	4770      	bx	lr
  2ca84e:	46c0      	nop			(mov r8, r8)
  2ca850:	003a9340 	.word	0x003a9340
  2ca854:	00002d38 	.word	0x00002d38
