/* _ZN14ScriptCommands8ActorDieD1Ev
 * ScriptCommands::ActorDie::~ActorDie()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70338
 * Address: 0x002ec2d1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70338
 * Status: analysis listing
 */

002ec2d0 <_ZN14ScriptCommands8ActorDieD1Ev>:
  2ec2d0:	b510      	push	{r4, lr}
  2ec2d2:	4b09      	ldr	r3, [pc, #36]	(2ec2f8 <_ZN14ScriptCommands8ActorDieD1Ev+0x28>)
  2ec2d4:	4a09      	ldr	r2, [pc, #36]	(2ec2fc <_ZN14ScriptCommands8ActorDieD1Ev+0x2c>)
  2ec2d6:	1c04      	adds	r4, r0, #0
  2ec2d8:	447b      	add	r3, pc
  2ec2da:	589a      	ldr	r2, [r3, r2]
  2ec2dc:	3208      	adds	r2, #8
  2ec2de:	6002      	str	r2, [r0, #0]
  2ec2e0:	4a07      	ldr	r2, [pc, #28]	(2ec300 <_ZN14ScriptCommands8ActorDieD1Ev+0x30>)
  2ec2e2:	589a      	ldr	r2, [r3, r2]
  2ec2e4:	3208      	adds	r2, #8
  2ec2e6:	6082      	str	r2, [r0, #8]
  2ec2e8:	6980      	ldr	r0, [r0, #24]
  2ec2ea:	2800      	cmp	r0, #0
  2ec2ec:	d001      	beq.n	2ec2f2 <_ZN14ScriptCommands8ActorDieD1Ev+0x22>
  2ec2ee:	f795 f893 	bl	281418 <_ZdaPv>
  2ec2f2:	1c20      	adds	r0, r4, #0
  2ec2f4:	bd10      	pop	{r4, pc}
  2ec2f6:	46c0      	nop			(mov r8, r8)
  2ec2f8:	003878ac 	.word	0x003878ac
  2ec2fc:	00000d14 	.word	0x00000d14
  2ec300:	00000648 	.word	0x00000648
