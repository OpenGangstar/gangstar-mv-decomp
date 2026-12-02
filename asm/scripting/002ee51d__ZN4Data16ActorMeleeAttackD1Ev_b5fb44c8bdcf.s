/* _ZN4Data16ActorMeleeAttackD1Ev
 * Data::ActorMeleeAttack::~ActorMeleeAttack()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67678
 * Address: 0x002ee51d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorMeleeAttack
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67678
 * Status: analysis listing
 */

002ee51c <_ZN4Data16ActorMeleeAttackD1Ev>:
  2ee51c:	b510      	push	{r4, lr}
  2ee51e:	4b07      	ldr	r3, [pc, #28]	(2ee53c <_ZN4Data16ActorMeleeAttackD1Ev+0x20>)
  2ee520:	4a07      	ldr	r2, [pc, #28]	(2ee540 <_ZN4Data16ActorMeleeAttackD1Ev+0x24>)
  2ee522:	1c04      	adds	r4, r0, #0
  2ee524:	447b      	add	r3, pc
  2ee526:	589a      	ldr	r2, [r3, r2]
  2ee528:	3208      	adds	r2, #8
  2ee52a:	6002      	str	r2, [r0, #0]
  2ee52c:	68c0      	ldr	r0, [r0, #12]
  2ee52e:	2800      	cmp	r0, #0
  2ee530:	d001      	beq.n	2ee536 <_ZN4Data16ActorMeleeAttackD1Ev+0x1a>
  2ee532:	f792 ff71 	bl	281418 <_ZdaPv>
  2ee536:	1c20      	adds	r0, r4, #0
  2ee538:	bd10      	pop	{r4, pc}
  2ee53a:	46c0      	nop			(mov r8, r8)
  2ee53c:	00385660 	.word	0x00385660
  2ee540:	0000247c 	.word	0x0000247c
