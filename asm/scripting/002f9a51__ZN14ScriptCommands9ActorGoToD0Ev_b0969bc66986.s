/* _ZN14ScriptCommands9ActorGoToD0Ev
 * ScriptCommands::ActorGoTo::~ActorGoTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52195
 * Address: 0x002f9a51  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52195
 * Status: analysis listing
 */

002f9a50 <_ZN14ScriptCommands9ActorGoToD0Ev>:
  2f9a50:	b510      	push	{r4, lr}
  2f9a52:	4b0a      	ldr	r3, [pc, #40]	(2f9a7c <_ZN14ScriptCommands9ActorGoToD0Ev+0x2c>)
  2f9a54:	4a0a      	ldr	r2, [pc, #40]	(2f9a80 <_ZN14ScriptCommands9ActorGoToD0Ev+0x30>)
  2f9a56:	1c04      	adds	r4, r0, #0
  2f9a58:	447b      	add	r3, pc
  2f9a5a:	589a      	ldr	r2, [r3, r2]
  2f9a5c:	3208      	adds	r2, #8
  2f9a5e:	6002      	str	r2, [r0, #0]
  2f9a60:	4a08      	ldr	r2, [pc, #32]	(2f9a84 <_ZN14ScriptCommands9ActorGoToD0Ev+0x34>)
  2f9a62:	589a      	ldr	r2, [r3, r2]
  2f9a64:	3208      	adds	r2, #8
  2f9a66:	6082      	str	r2, [r0, #8]
  2f9a68:	6940      	ldr	r0, [r0, #20]
  2f9a6a:	2800      	cmp	r0, #0
  2f9a6c:	d001      	beq.n	2f9a72 <_ZN14ScriptCommands9ActorGoToD0Ev+0x22>
  2f9a6e:	f787 fcd3 	bl	281418 <_ZdaPv>
  2f9a72:	1c20      	adds	r0, r4, #0
  2f9a74:	f787 fcd6 	bl	281424 <_ZdlPv>
  2f9a78:	1c20      	adds	r0, r4, #0
  2f9a7a:	bd10      	pop	{r4, pc}
  2f9a7c:	0037a12c 	.word	0x0037a12c
  2f9a80:	00000c40 	.word	0x00000c40
  2f9a84:	00002488 	.word	0x00002488
