/* _ZN14ScriptCommands10PropAttachD0Ev
 * ScriptCommands::PropAttach::~PropAttach()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62879
 * Address: 0x002f8f55  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62879
 * Status: analysis listing
 */

002f8f54 <_ZN14ScriptCommands10PropAttachD0Ev>:
  2f8f54:	b510      	push	{r4, lr}
  2f8f56:	4b0a      	ldr	r3, [pc, #40]	(2f8f80 <_ZN14ScriptCommands10PropAttachD0Ev+0x2c>)
  2f8f58:	4a0a      	ldr	r2, [pc, #40]	(2f8f84 <_ZN14ScriptCommands10PropAttachD0Ev+0x30>)
  2f8f5a:	1c04      	adds	r4, r0, #0
  2f8f5c:	447b      	add	r3, pc
  2f8f5e:	589a      	ldr	r2, [r3, r2]
  2f8f60:	3208      	adds	r2, #8
  2f8f62:	6002      	str	r2, [r0, #0]
  2f8f64:	4a08      	ldr	r2, [pc, #32]	(2f8f88 <_ZN14ScriptCommands10PropAttachD0Ev+0x34>)
  2f8f66:	589a      	ldr	r2, [r3, r2]
  2f8f68:	3208      	adds	r2, #8
  2f8f6a:	6082      	str	r2, [r0, #8]
  2f8f6c:	6980      	ldr	r0, [r0, #24]
  2f8f6e:	2800      	cmp	r0, #0
  2f8f70:	d001      	beq.n	2f8f76 <_ZN14ScriptCommands10PropAttachD0Ev+0x22>
  2f8f72:	f788 fa51 	bl	281418 <_ZdaPv>
  2f8f76:	1c20      	adds	r0, r4, #0
  2f8f78:	f788 fa54 	bl	281424 <_ZdlPv>
  2f8f7c:	1c20      	adds	r0, r4, #0
  2f8f7e:	bd10      	pop	{r4, pc}
  2f8f80:	0037ac28 	.word	0x0037ac28
  2f8f84:	00001dcc 	.word	0x00001dcc
  2f8f88:	00003598 	.word	0x00003598
