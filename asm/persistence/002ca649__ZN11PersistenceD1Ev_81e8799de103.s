/* _ZN11PersistenceD1Ev
 * Persistence::~Persistence()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52337
 * Address: 0x002ca649  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52337
 * Status: analysis listing
 */

002ca648 <_ZN11PersistenceD1Ev>:
  2ca648:	4b03      	ldr	r3, [pc, #12]	(2ca658 <_ZN11PersistenceD1Ev+0x10>)
  2ca64a:	4a04      	ldr	r2, [pc, #16]	(2ca65c <_ZN11PersistenceD1Ev+0x14>)
  2ca64c:	447b      	add	r3, pc
  2ca64e:	589a      	ldr	r2, [r3, r2]
  2ca650:	3208      	adds	r2, #8
  2ca652:	6002      	str	r2, [r0, #0]
  2ca654:	4770      	bx	lr
  2ca656:	46c0      	nop			(mov r8, r8)
  2ca658:	003a9538 	.word	0x003a9538
  2ca65c:	00002c68 	.word	0x00002c68
