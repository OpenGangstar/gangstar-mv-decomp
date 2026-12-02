/* _ZN11Persistence12BlockIntPairD1Ev
 * Persistence::BlockIntPair::~BlockIntPair()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70839
 * Address: 0x002ca829  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70839
 * Status: analysis listing
 */

002ca828 <_ZN11Persistence12BlockIntPairD1Ev>:
  2ca828:	4b03      	ldr	r3, [pc, #12]	(2ca838 <_ZN11Persistence12BlockIntPairD1Ev+0x10>)
  2ca82a:	4a04      	ldr	r2, [pc, #16]	(2ca83c <_ZN11Persistence12BlockIntPairD1Ev+0x14>)
  2ca82c:	447b      	add	r3, pc
  2ca82e:	589a      	ldr	r2, [r3, r2]
  2ca830:	3208      	adds	r2, #8
  2ca832:	6002      	str	r2, [r0, #0]
  2ca834:	4770      	bx	lr
  2ca836:	46c0      	nop			(mov r8, r8)
  2ca838:	003a9358 	.word	0x003a9358
  2ca83c:	00002d38 	.word	0x00002d38
