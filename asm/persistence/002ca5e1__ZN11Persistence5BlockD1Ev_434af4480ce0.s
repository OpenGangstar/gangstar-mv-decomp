/* _ZN11Persistence5BlockD1Ev
 * Persistence::Block::~Block()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70820
 * Address: 0x002ca5e1  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70820
 * Status: analysis listing
 */

002ca5e0 <_ZN11Persistence5BlockD1Ev>:
  2ca5e0:	4b03      	ldr	r3, [pc, #12]	(2ca5f0 <_ZN11Persistence5BlockD1Ev+0x10>)
  2ca5e2:	4a04      	ldr	r2, [pc, #16]	(2ca5f4 <_ZN11Persistence5BlockD1Ev+0x14>)
  2ca5e4:	447b      	add	r3, pc
  2ca5e6:	589a      	ldr	r2, [r3, r2]
  2ca5e8:	3208      	adds	r2, #8
  2ca5ea:	6002      	str	r2, [r0, #0]
  2ca5ec:	4770      	bx	lr
  2ca5ee:	46c0      	nop			(mov r8, r8)
  2ca5f0:	003a95a0 	.word	0x003a95a0
  2ca5f4:	00002d38 	.word	0x00002d38
