/* _ZN14ScriptCommands12ActorCopStopD0Ev
 * ScriptCommands::ActorCopStop::~ActorCopStop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54582
 * Address: 0x002f8835  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54582
 * Status: analysis listing
 */

002f8834 <_ZN14ScriptCommands12ActorCopStopD0Ev>:
  2f8834:	b510      	push	{r4, lr}
  2f8836:	4b0a      	ldr	r3, [pc, #40]	(2f8860 <_ZN14ScriptCommands12ActorCopStopD0Ev+0x2c>)
  2f8838:	4a0a      	ldr	r2, [pc, #40]	(2f8864 <_ZN14ScriptCommands12ActorCopStopD0Ev+0x30>)
  2f883a:	1c04      	adds	r4, r0, #0
  2f883c:	447b      	add	r3, pc
  2f883e:	589a      	ldr	r2, [r3, r2]
  2f8840:	3208      	adds	r2, #8
  2f8842:	6002      	str	r2, [r0, #0]
  2f8844:	4a08      	ldr	r2, [pc, #32]	(2f8868 <_ZN14ScriptCommands12ActorCopStopD0Ev+0x34>)
  2f8846:	589a      	ldr	r2, [r3, r2]
  2f8848:	3208      	adds	r2, #8
  2f884a:	6082      	str	r2, [r0, #8]
  2f884c:	6940      	ldr	r0, [r0, #20]
  2f884e:	2800      	cmp	r0, #0
  2f8850:	d001      	beq.n	2f8856 <_ZN14ScriptCommands12ActorCopStopD0Ev+0x22>
  2f8852:	f788 fde1 	bl	281418 <_ZdaPv>
  2f8856:	1c20      	adds	r0, r4, #0
  2f8858:	f788 fde4 	bl	281424 <_ZdlPv>
  2f885c:	1c20      	adds	r0, r4, #0
  2f885e:	bd10      	pop	{r4, pc}
  2f8860:	0037b348 	.word	0x0037b348
  2f8864:	00001b50 	.word	0x00001b50
  2f8868:	00002ce0 	.word	0x00002ce0
