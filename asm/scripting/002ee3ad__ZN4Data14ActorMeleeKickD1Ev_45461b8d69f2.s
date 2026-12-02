/* _ZN4Data14ActorMeleeKickD1Ev
 * Data::ActorMeleeKick::~ActorMeleeKick()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57593
 * Address: 0x002ee3ad  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorMeleeKick
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57593
 * Status: analysis listing
 */

002ee3ac <_ZN4Data14ActorMeleeKickD1Ev>:
  2ee3ac:	b510      	push	{r4, lr}
  2ee3ae:	4b07      	ldr	r3, [pc, #28]	(2ee3cc <_ZN4Data14ActorMeleeKickD1Ev+0x20>)
  2ee3b0:	4a07      	ldr	r2, [pc, #28]	(2ee3d0 <_ZN4Data14ActorMeleeKickD1Ev+0x24>)
  2ee3b2:	1c04      	adds	r4, r0, #0
  2ee3b4:	447b      	add	r3, pc
  2ee3b6:	589a      	ldr	r2, [r3, r2]
  2ee3b8:	3208      	adds	r2, #8
  2ee3ba:	6002      	str	r2, [r0, #0]
  2ee3bc:	68c0      	ldr	r0, [r0, #12]
  2ee3be:	2800      	cmp	r0, #0
  2ee3c0:	d001      	beq.n	2ee3c6 <_ZN4Data14ActorMeleeKickD1Ev+0x1a>
  2ee3c2:	f793 f829 	bl	281418 <_ZdaPv>
  2ee3c6:	1c20      	adds	r0, r4, #0
  2ee3c8:	bd10      	pop	{r4, pc}
  2ee3ca:	46c0      	nop			(mov r8, r8)
  2ee3cc:	003857d0 	.word	0x003857d0
  2ee3d0:	00002f48 	.word	0x00002f48
