/* _ZN14ScriptCommands16ActorMeleeFlinchD1Ev
 * ScriptCommands::ActorMeleeFlinch::~ActorMeleeFlinch()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46992
 * Address: 0x002ee3e9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46992
 * Status: analysis listing
 */

002ee3e8 <_ZN14ScriptCommands16ActorMeleeFlinchD1Ev>:
  2ee3e8:	b510      	push	{r4, lr}
  2ee3ea:	4b09      	ldr	r3, [pc, #36]	(2ee410 <_ZN14ScriptCommands16ActorMeleeFlinchD1Ev+0x28>)
  2ee3ec:	4a09      	ldr	r2, [pc, #36]	(2ee414 <_ZN14ScriptCommands16ActorMeleeFlinchD1Ev+0x2c>)
  2ee3ee:	1c04      	adds	r4, r0, #0
  2ee3f0:	447b      	add	r3, pc
  2ee3f2:	589a      	ldr	r2, [r3, r2]
  2ee3f4:	3208      	adds	r2, #8
  2ee3f6:	6002      	str	r2, [r0, #0]
  2ee3f8:	4a07      	ldr	r2, [pc, #28]	(2ee418 <_ZN14ScriptCommands16ActorMeleeFlinchD1Ev+0x30>)
  2ee3fa:	589a      	ldr	r2, [r3, r2]
  2ee3fc:	3208      	adds	r2, #8
  2ee3fe:	6082      	str	r2, [r0, #8]
  2ee400:	6940      	ldr	r0, [r0, #20]
  2ee402:	2800      	cmp	r0, #0
  2ee404:	d001      	beq.n	2ee40a <_ZN14ScriptCommands16ActorMeleeFlinchD1Ev+0x22>
  2ee406:	f793 f807 	bl	281418 <_ZdaPv>
  2ee40a:	1c20      	adds	r0, r4, #0
  2ee40c:	bd10      	pop	{r4, pc}
  2ee40e:	46c0      	nop			(mov r8, r8)
  2ee410:	00385794 	.word	0x00385794
  2ee414:	00002be8 	.word	0x00002be8
  2ee418:	00000884 	.word	0x00000884
