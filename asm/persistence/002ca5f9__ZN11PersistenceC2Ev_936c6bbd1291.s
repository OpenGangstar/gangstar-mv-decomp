/* _ZN11PersistenceC2Ev
 * Persistence::Persistence()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54325
 * Address: 0x002ca5f9  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54325
 * Status: analysis listing
 */

002ca5f8 <_ZN11PersistenceC2Ev>:
  2ca5f8:	4b04      	ldr	r3, [pc, #16]	(2ca60c <_ZN11PersistenceC2Ev+0x14>)
  2ca5fa:	4a05      	ldr	r2, [pc, #20]	(2ca610 <_ZN11PersistenceC2Ev+0x18>)
  2ca5fc:	447b      	add	r3, pc
  2ca5fe:	589a      	ldr	r2, [r3, r2]
  2ca600:	2300      	movs	r3, #0
  2ca602:	6043      	str	r3, [r0, #4]
  2ca604:	3208      	adds	r2, #8
  2ca606:	6002      	str	r2, [r0, #0]
  2ca608:	4770      	bx	lr
  2ca60a:	46c0      	nop			(mov r8, r8)
  2ca60c:	003a9588 	.word	0x003a9588
  2ca610:	00002c68 	.word	0x00002c68
