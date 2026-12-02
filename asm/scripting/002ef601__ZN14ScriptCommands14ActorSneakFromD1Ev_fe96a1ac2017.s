/* _ZN14ScriptCommands14ActorSneakFromD1Ev
 * ScriptCommands::ActorSneakFrom::~ActorSneakFrom()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71447
 * Address: 0x002ef601  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71447
 * Status: analysis listing
 */

002ef600 <_ZN14ScriptCommands14ActorSneakFromD1Ev>:
  2ef600:	b510      	push	{r4, lr}
  2ef602:	4b09      	ldr	r3, [pc, #36]	(2ef628 <_ZN14ScriptCommands14ActorSneakFromD1Ev+0x28>)
  2ef604:	4a09      	ldr	r2, [pc, #36]	(2ef62c <_ZN14ScriptCommands14ActorSneakFromD1Ev+0x2c>)
  2ef606:	1c04      	adds	r4, r0, #0
  2ef608:	447b      	add	r3, pc
  2ef60a:	589a      	ldr	r2, [r3, r2]
  2ef60c:	3208      	adds	r2, #8
  2ef60e:	6002      	str	r2, [r0, #0]
  2ef610:	4a07      	ldr	r2, [pc, #28]	(2ef630 <_ZN14ScriptCommands14ActorSneakFromD1Ev+0x30>)
  2ef612:	589a      	ldr	r2, [r3, r2]
  2ef614:	3208      	adds	r2, #8
  2ef616:	6082      	str	r2, [r0, #8]
  2ef618:	6980      	ldr	r0, [r0, #24]
  2ef61a:	2800      	cmp	r0, #0
  2ef61c:	d001      	beq.n	2ef622 <_ZN14ScriptCommands14ActorSneakFromD1Ev+0x22>
  2ef61e:	f791 fefb 	bl	281418 <_ZdaPv>
  2ef622:	1c20      	adds	r0, r4, #0
  2ef624:	bd10      	pop	{r4, pc}
  2ef626:	46c0      	nop			(mov r8, r8)
  2ef628:	0038457c 	.word	0x0038457c
  2ef62c:	00003080 	.word	0x00003080
  2ef630:	00002130 	.word	0x00002130
