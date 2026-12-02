/* _ZN11PersistenceC1Ev
 * Persistence::Persistence()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48259
 * Address: 0x002ca615  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48259
 * Status: analysis listing
 */

002ca614 <_ZN11PersistenceC1Ev>:
  2ca614:	4b04      	ldr	r3, [pc, #16]	(2ca628 <_ZN11PersistenceC1Ev+0x14>)
  2ca616:	4a05      	ldr	r2, [pc, #20]	(2ca62c <_ZN11PersistenceC1Ev+0x18>)
  2ca618:	447b      	add	r3, pc
  2ca61a:	589a      	ldr	r2, [r3, r2]
  2ca61c:	2300      	movs	r3, #0
  2ca61e:	6043      	str	r3, [r0, #4]
  2ca620:	3208      	adds	r2, #8
  2ca622:	6002      	str	r2, [r0, #0]
  2ca624:	4770      	bx	lr
  2ca626:	46c0      	nop			(mov r8, r8)
  2ca628:	003a956c 	.word	0x003a956c
  2ca62c:	00002c68 	.word	0x00002c68
