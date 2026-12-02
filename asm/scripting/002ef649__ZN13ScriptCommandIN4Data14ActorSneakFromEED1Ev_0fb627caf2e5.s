/* _ZN13ScriptCommandIN4Data14ActorSneakFromEED1Ev
 * ScriptCommand<Data::ActorSneakFrom>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60543
 * Address: 0x002ef649  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60543
 * Status: analysis listing
 */

002ef648 <_ZN13ScriptCommandIN4Data14ActorSneakFromEED1Ev>:
  2ef648:	b510      	push	{r4, lr}
  2ef64a:	4b09      	ldr	r3, [pc, #36]	(2ef670 <_ZN13ScriptCommandIN4Data14ActorSneakFromEED1Ev+0x28>)
  2ef64c:	4a09      	ldr	r2, [pc, #36]	(2ef674 <_ZN13ScriptCommandIN4Data14ActorSneakFromEED1Ev+0x2c>)
  2ef64e:	1c04      	adds	r4, r0, #0
  2ef650:	447b      	add	r3, pc
  2ef652:	589a      	ldr	r2, [r3, r2]
  2ef654:	3208      	adds	r2, #8
  2ef656:	6002      	str	r2, [r0, #0]
  2ef658:	4a07      	ldr	r2, [pc, #28]	(2ef678 <_ZN13ScriptCommandIN4Data14ActorSneakFromEED1Ev+0x30>)
  2ef65a:	589a      	ldr	r2, [r3, r2]
  2ef65c:	3208      	adds	r2, #8
  2ef65e:	6082      	str	r2, [r0, #8]
  2ef660:	6980      	ldr	r0, [r0, #24]
  2ef662:	2800      	cmp	r0, #0
  2ef664:	d001      	beq.n	2ef66a <_ZN13ScriptCommandIN4Data14ActorSneakFromEED1Ev+0x22>
  2ef666:	f791 fed7 	bl	281418 <_ZdaPv>
  2ef66a:	1c20      	adds	r0, r4, #0
  2ef66c:	bd10      	pop	{r4, pc}
  2ef66e:	46c0      	nop			(mov r8, r8)
  2ef670:	00384534 	.word	0x00384534
  2ef674:	00003080 	.word	0x00003080
  2ef678:	00002130 	.word	0x00002130
