/* _ZN13ScriptCommandIN4Data10PropAttachEED1Ev
 * ScriptCommand<Data::PropAttach>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58441
 * Address: 0x002f0ee1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58441
 * Status: analysis listing
 */

002f0ee0 <_ZN13ScriptCommandIN4Data10PropAttachEED1Ev>:
  2f0ee0:	b510      	push	{r4, lr}
  2f0ee2:	4b09      	ldr	r3, [pc, #36]	(2f0f08 <_ZN13ScriptCommandIN4Data10PropAttachEED1Ev+0x28>)
  2f0ee4:	4a09      	ldr	r2, [pc, #36]	(2f0f0c <_ZN13ScriptCommandIN4Data10PropAttachEED1Ev+0x2c>)
  2f0ee6:	1c04      	adds	r4, r0, #0
  2f0ee8:	447b      	add	r3, pc
  2f0eea:	589a      	ldr	r2, [r3, r2]
  2f0eec:	3208      	adds	r2, #8
  2f0eee:	6002      	str	r2, [r0, #0]
  2f0ef0:	4a07      	ldr	r2, [pc, #28]	(2f0f10 <_ZN13ScriptCommandIN4Data10PropAttachEED1Ev+0x30>)
  2f0ef2:	589a      	ldr	r2, [r3, r2]
  2f0ef4:	3208      	adds	r2, #8
  2f0ef6:	6082      	str	r2, [r0, #8]
  2f0ef8:	6980      	ldr	r0, [r0, #24]
  2f0efa:	2800      	cmp	r0, #0
  2f0efc:	d001      	beq.n	2f0f02 <_ZN13ScriptCommandIN4Data10PropAttachEED1Ev+0x22>
  2f0efe:	f790 fa8b 	bl	281418 <_ZdaPv>
  2f0f02:	1c20      	adds	r0, r4, #0
  2f0f04:	bd10      	pop	{r4, pc}
  2f0f06:	46c0      	nop			(mov r8, r8)
  2f0f08:	00382c9c 	.word	0x00382c9c
  2f0f0c:	00001dcc 	.word	0x00001dcc
  2f0f10:	00003598 	.word	0x00003598
