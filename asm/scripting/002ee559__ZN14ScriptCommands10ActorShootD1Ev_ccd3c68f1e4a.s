/* _ZN14ScriptCommands10ActorShootD1Ev
 * ScriptCommands::ActorShoot::~ActorShoot()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71798
 * Address: 0x002ee559  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71798
 * Status: analysis listing
 */

002ee558 <_ZN14ScriptCommands10ActorShootD1Ev>:
  2ee558:	b510      	push	{r4, lr}
  2ee55a:	4b09      	ldr	r3, [pc, #36]	(2ee580 <_ZN14ScriptCommands10ActorShootD1Ev+0x28>)
  2ee55c:	4a09      	ldr	r2, [pc, #36]	(2ee584 <_ZN14ScriptCommands10ActorShootD1Ev+0x2c>)
  2ee55e:	1c04      	adds	r4, r0, #0
  2ee560:	447b      	add	r3, pc
  2ee562:	589a      	ldr	r2, [r3, r2]
  2ee564:	3208      	adds	r2, #8
  2ee566:	6002      	str	r2, [r0, #0]
  2ee568:	4a07      	ldr	r2, [pc, #28]	(2ee588 <_ZN14ScriptCommands10ActorShootD1Ev+0x30>)
  2ee56a:	589a      	ldr	r2, [r3, r2]
  2ee56c:	3208      	adds	r2, #8
  2ee56e:	6082      	str	r2, [r0, #8]
  2ee570:	6940      	ldr	r0, [r0, #20]
  2ee572:	2800      	cmp	r0, #0
  2ee574:	d001      	beq.n	2ee57a <_ZN14ScriptCommands10ActorShootD1Ev+0x22>
  2ee576:	f792 ff4f 	bl	281418 <_ZdaPv>
  2ee57a:	1c20      	adds	r0, r4, #0
  2ee57c:	bd10      	pop	{r4, pc}
  2ee57e:	46c0      	nop			(mov r8, r8)
  2ee580:	00385624 	.word	0x00385624
  2ee584:	000029b0 	.word	0x000029b0
  2ee588:	000024b0 	.word	0x000024b0
