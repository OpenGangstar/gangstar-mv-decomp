/* _ZN14ScriptCommands17ActorArrestTargetD0Ev
 * ScriptCommands::ActorArrestTarget::~ActorArrestTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66233
 * Address: 0x002f8bc5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66233
 * Status: analysis listing
 */

002f8bc4 <_ZN14ScriptCommands17ActorArrestTargetD0Ev>:
  2f8bc4:	b510      	push	{r4, lr}
  2f8bc6:	4b0a      	ldr	r3, [pc, #40]	(2f8bf0 <_ZN14ScriptCommands17ActorArrestTargetD0Ev+0x2c>)
  2f8bc8:	4a0a      	ldr	r2, [pc, #40]	(2f8bf4 <_ZN14ScriptCommands17ActorArrestTargetD0Ev+0x30>)
  2f8bca:	1c04      	adds	r4, r0, #0
  2f8bcc:	447b      	add	r3, pc
  2f8bce:	589a      	ldr	r2, [r3, r2]
  2f8bd0:	3208      	adds	r2, #8
  2f8bd2:	6002      	str	r2, [r0, #0]
  2f8bd4:	4a08      	ldr	r2, [pc, #32]	(2f8bf8 <_ZN14ScriptCommands17ActorArrestTargetD0Ev+0x34>)
  2f8bd6:	589a      	ldr	r2, [r3, r2]
  2f8bd8:	3208      	adds	r2, #8
  2f8bda:	6082      	str	r2, [r0, #8]
  2f8bdc:	6940      	ldr	r0, [r0, #20]
  2f8bde:	2800      	cmp	r0, #0
  2f8be0:	d001      	beq.n	2f8be6 <_ZN14ScriptCommands17ActorArrestTargetD0Ev+0x22>
  2f8be2:	f788 fc19 	bl	281418 <_ZdaPv>
  2f8be6:	1c20      	adds	r0, r4, #0
  2f8be8:	f788 fc1c 	bl	281424 <_ZdlPv>
  2f8bec:	1c20      	adds	r0, r4, #0
  2f8bee:	bd10      	pop	{r4, pc}
  2f8bf0:	0037afb8 	.word	0x0037afb8
  2f8bf4:	00002688 	.word	0x00002688
  2f8bf8:	00001ae0 	.word	0x00001ae0
