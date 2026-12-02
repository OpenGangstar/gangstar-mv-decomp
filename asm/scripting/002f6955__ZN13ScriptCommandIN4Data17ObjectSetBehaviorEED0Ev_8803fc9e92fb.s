/* _ZN13ScriptCommandIN4Data17ObjectSetBehaviorEED0Ev
 * ScriptCommand<Data::ObjectSetBehavior>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67472
 * Address: 0x002f6955  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67472
 * Status: analysis listing
 */

002f6954 <_ZN13ScriptCommandIN4Data17ObjectSetBehaviorEED0Ev>:
  2f6954:	b510      	push	{r4, lr}
  2f6956:	4b0a      	ldr	r3, [pc, #40]	(2f6980 <_ZN13ScriptCommandIN4Data17ObjectSetBehaviorEED0Ev+0x2c>)
  2f6958:	4a0a      	ldr	r2, [pc, #40]	(2f6984 <_ZN13ScriptCommandIN4Data17ObjectSetBehaviorEED0Ev+0x30>)
  2f695a:	1c04      	adds	r4, r0, #0
  2f695c:	447b      	add	r3, pc
  2f695e:	589a      	ldr	r2, [r3, r2]
  2f6960:	3208      	adds	r2, #8
  2f6962:	6002      	str	r2, [r0, #0]
  2f6964:	4a08      	ldr	r2, [pc, #32]	(2f6988 <_ZN13ScriptCommandIN4Data17ObjectSetBehaviorEED0Ev+0x34>)
  2f6966:	589a      	ldr	r2, [r3, r2]
  2f6968:	3208      	adds	r2, #8
  2f696a:	6082      	str	r2, [r0, #8]
  2f696c:	6980      	ldr	r0, [r0, #24]
  2f696e:	2800      	cmp	r0, #0
  2f6970:	d001      	beq.n	2f6976 <_ZN13ScriptCommandIN4Data17ObjectSetBehaviorEED0Ev+0x22>
  2f6972:	f78a fd51 	bl	281418 <_ZdaPv>
  2f6976:	1c20      	adds	r0, r4, #0
  2f6978:	f78a fd54 	bl	281424 <_ZdlPv>
  2f697c:	1c20      	adds	r0, r4, #0
  2f697e:	bd10      	pop	{r4, pc}
  2f6980:	0037d228 	.word	0x0037d228
  2f6984:	00001764 	.word	0x00001764
  2f6988:	00001a2c 	.word	0x00001a2c
