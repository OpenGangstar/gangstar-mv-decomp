/* _ZN14ScriptCommands17ActorArrestTargetD1Ev
 * ScriptCommands::ActorArrestTarget::~ActorArrestTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62319
 * Address: 0x002eda51  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62319
 * Status: analysis listing
 */

002eda50 <_ZN14ScriptCommands17ActorArrestTargetD1Ev>:
  2eda50:	b510      	push	{r4, lr}
  2eda52:	4b09      	ldr	r3, [pc, #36]	(2eda78 <_ZN14ScriptCommands17ActorArrestTargetD1Ev+0x28>)
  2eda54:	4a09      	ldr	r2, [pc, #36]	(2eda7c <_ZN14ScriptCommands17ActorArrestTargetD1Ev+0x2c>)
  2eda56:	1c04      	adds	r4, r0, #0
  2eda58:	447b      	add	r3, pc
  2eda5a:	589a      	ldr	r2, [r3, r2]
  2eda5c:	3208      	adds	r2, #8
  2eda5e:	6002      	str	r2, [r0, #0]
  2eda60:	4a07      	ldr	r2, [pc, #28]	(2eda80 <_ZN14ScriptCommands17ActorArrestTargetD1Ev+0x30>)
  2eda62:	589a      	ldr	r2, [r3, r2]
  2eda64:	3208      	adds	r2, #8
  2eda66:	6082      	str	r2, [r0, #8]
  2eda68:	6940      	ldr	r0, [r0, #20]
  2eda6a:	2800      	cmp	r0, #0
  2eda6c:	d001      	beq.n	2eda72 <_ZN14ScriptCommands17ActorArrestTargetD1Ev+0x22>
  2eda6e:	f793 fcd3 	bl	281418 <_ZdaPv>
  2eda72:	1c20      	adds	r0, r4, #0
  2eda74:	bd10      	pop	{r4, pc}
  2eda76:	46c0      	nop			(mov r8, r8)
  2eda78:	0038612c 	.word	0x0038612c
  2eda7c:	00002688 	.word	0x00002688
  2eda80:	00001ae0 	.word	0x00001ae0
