/* _ZNK9Character8isPlayerEv
 * Character::isPlayer() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66027
 * Address: 0x0030c451  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66027
 * Status: analysis listing
 */

0030c450 <_ZNK9Character8isPlayerEv>:
  30c450:	4b05      	ldr	r3, [pc, #20]	(30c468 <_ZNK9Character8isPlayerEv+0x18>)
  30c452:	4a06      	ldr	r2, [pc, #24]	(30c46c <_ZNK9Character8isPlayerEv+0x1c>)
  30c454:	447b      	add	r3, pc
  30c456:	589a      	ldr	r2, [r3, r2]
  30c458:	2324      	movs	r3, #36
  30c45a:	5cc3      	ldrb	r3, [r0, r3]
  30c45c:	56d0      	ldrsb	r0, [r2, r3]
  30c45e:	380b      	subs	r0, #11
  30c460:	4243      	negs	r3, r0
  30c462:	4158      	adcs	r0, r3
  30c464:	4770      	bx	lr
  30c466:	46c0      	nop			(mov r8, r8)
  30c468:	00367730 	.word	0x00367730
  30c46c:	000005a4 	.word	0x000005a4
