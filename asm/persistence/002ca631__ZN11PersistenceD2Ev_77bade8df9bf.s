/* _ZN11PersistenceD2Ev
 * Persistence::~Persistence()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61678
 * Address: 0x002ca631  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61678
 * Status: analysis listing
 */

002ca630 <_ZN11PersistenceD2Ev>:
  2ca630:	4b03      	ldr	r3, [pc, #12]	(2ca640 <_ZN11PersistenceD2Ev+0x10>)
  2ca632:	4a04      	ldr	r2, [pc, #16]	(2ca644 <_ZN11PersistenceD2Ev+0x14>)
  2ca634:	447b      	add	r3, pc
  2ca636:	589a      	ldr	r2, [r3, r2]
  2ca638:	3208      	adds	r2, #8
  2ca63a:	6002      	str	r2, [r0, #0]
  2ca63c:	4770      	bx	lr
  2ca63e:	46c0      	nop			(mov r8, r8)
  2ca640:	003a9550 	.word	0x003a9550
  2ca644:	00002c68 	.word	0x00002c68
