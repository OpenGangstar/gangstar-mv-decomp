/* _ZN13ScriptCommandIN4Data12ActorSetMoodEED1Ev
 * ScriptCommand<Data::ActorSetMood>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57369
 * Address: 0x002ed701  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57369
 * Status: analysis listing
 */

002ed700 <_ZN13ScriptCommandIN4Data12ActorSetMoodEED1Ev>:
  2ed700:	b510      	push	{r4, lr}
  2ed702:	4b09      	ldr	r3, [pc, #36]	(2ed728 <_ZN13ScriptCommandIN4Data12ActorSetMoodEED1Ev+0x28>)
  2ed704:	4a09      	ldr	r2, [pc, #36]	(2ed72c <_ZN13ScriptCommandIN4Data12ActorSetMoodEED1Ev+0x2c>)
  2ed706:	1c04      	adds	r4, r0, #0
  2ed708:	447b      	add	r3, pc
  2ed70a:	589a      	ldr	r2, [r3, r2]
  2ed70c:	3208      	adds	r2, #8
  2ed70e:	6002      	str	r2, [r0, #0]
  2ed710:	4a07      	ldr	r2, [pc, #28]	(2ed730 <_ZN13ScriptCommandIN4Data12ActorSetMoodEED1Ev+0x30>)
  2ed712:	589a      	ldr	r2, [r3, r2]
  2ed714:	3208      	adds	r2, #8
  2ed716:	6082      	str	r2, [r0, #8]
  2ed718:	6980      	ldr	r0, [r0, #24]
  2ed71a:	2800      	cmp	r0, #0
  2ed71c:	d001      	beq.n	2ed722 <_ZN13ScriptCommandIN4Data12ActorSetMoodEED1Ev+0x22>
  2ed71e:	f793 fe7b 	bl	281418 <_ZdaPv>
  2ed722:	1c20      	adds	r0, r4, #0
  2ed724:	bd10      	pop	{r4, pc}
  2ed726:	46c0      	nop			(mov r8, r8)
  2ed728:	0038647c 	.word	0x0038647c
  2ed72c:	000009f4 	.word	0x000009f4
  2ed730:	0000268c 	.word	0x0000268c
