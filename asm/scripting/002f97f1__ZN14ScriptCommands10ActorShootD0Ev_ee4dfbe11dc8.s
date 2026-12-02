/* _ZN14ScriptCommands10ActorShootD0Ev
 * ScriptCommands::ActorShoot::~ActorShoot()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64246
 * Address: 0x002f97f1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64246
 * Status: analysis listing
 */

002f97f0 <_ZN14ScriptCommands10ActorShootD0Ev>:
  2f97f0:	b510      	push	{r4, lr}
  2f97f2:	4b0a      	ldr	r3, [pc, #40]	(2f981c <_ZN14ScriptCommands10ActorShootD0Ev+0x2c>)
  2f97f4:	4a0a      	ldr	r2, [pc, #40]	(2f9820 <_ZN14ScriptCommands10ActorShootD0Ev+0x30>)
  2f97f6:	1c04      	adds	r4, r0, #0
  2f97f8:	447b      	add	r3, pc
  2f97fa:	589a      	ldr	r2, [r3, r2]
  2f97fc:	3208      	adds	r2, #8
  2f97fe:	6002      	str	r2, [r0, #0]
  2f9800:	4a08      	ldr	r2, [pc, #32]	(2f9824 <_ZN14ScriptCommands10ActorShootD0Ev+0x34>)
  2f9802:	589a      	ldr	r2, [r3, r2]
  2f9804:	3208      	adds	r2, #8
  2f9806:	6082      	str	r2, [r0, #8]
  2f9808:	6940      	ldr	r0, [r0, #20]
  2f980a:	2800      	cmp	r0, #0
  2f980c:	d001      	beq.n	2f9812 <_ZN14ScriptCommands10ActorShootD0Ev+0x22>
  2f980e:	f787 fe03 	bl	281418 <_ZdaPv>
  2f9812:	1c20      	adds	r0, r4, #0
  2f9814:	f787 fe06 	bl	281424 <_ZdlPv>
  2f9818:	1c20      	adds	r0, r4, #0
  2f981a:	bd10      	pop	{r4, pc}
  2f981c:	0037a38c 	.word	0x0037a38c
  2f9820:	000029b0 	.word	0x000029b0
  2f9824:	000024b0 	.word	0x000024b0
