/* _ZN14ScriptCommands14ActorSneakFromD0Ev
 * ScriptCommands::ActorSneakFrom::~ActorSneakFrom()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66778
 * Address: 0x002f937d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66778
 * Status: analysis listing
 */

002f937c <_ZN14ScriptCommands14ActorSneakFromD0Ev>:
  2f937c:	b510      	push	{r4, lr}
  2f937e:	4b0a      	ldr	r3, [pc, #40]	(2f93a8 <_ZN14ScriptCommands14ActorSneakFromD0Ev+0x2c>)
  2f9380:	4a0a      	ldr	r2, [pc, #40]	(2f93ac <_ZN14ScriptCommands14ActorSneakFromD0Ev+0x30>)
  2f9382:	1c04      	adds	r4, r0, #0
  2f9384:	447b      	add	r3, pc
  2f9386:	589a      	ldr	r2, [r3, r2]
  2f9388:	3208      	adds	r2, #8
  2f938a:	6002      	str	r2, [r0, #0]
  2f938c:	4a08      	ldr	r2, [pc, #32]	(2f93b0 <_ZN14ScriptCommands14ActorSneakFromD0Ev+0x34>)
  2f938e:	589a      	ldr	r2, [r3, r2]
  2f9390:	3208      	adds	r2, #8
  2f9392:	6082      	str	r2, [r0, #8]
  2f9394:	6980      	ldr	r0, [r0, #24]
  2f9396:	2800      	cmp	r0, #0
  2f9398:	d001      	beq.n	2f939e <_ZN14ScriptCommands14ActorSneakFromD0Ev+0x22>
  2f939a:	f788 f83d 	bl	281418 <_ZdaPv>
  2f939e:	1c20      	adds	r0, r4, #0
  2f93a0:	f788 f840 	bl	281424 <_ZdlPv>
  2f93a4:	1c20      	adds	r0, r4, #0
  2f93a6:	bd10      	pop	{r4, pc}
  2f93a8:	0037a800 	.word	0x0037a800
  2f93ac:	00003080 	.word	0x00003080
  2f93b0:	00002130 	.word	0x00002130
