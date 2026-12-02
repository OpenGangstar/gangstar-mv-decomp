/* _ZN14ScriptCommands15ActorFollowPathD0Ev
 * ScriptCommands::ActorFollowPath::~ActorFollowPath()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51585
 * Address: 0x002f9bcd  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51585
 * Status: analysis listing
 */

002f9bcc <_ZN14ScriptCommands15ActorFollowPathD0Ev>:
  2f9bcc:	b510      	push	{r4, lr}
  2f9bce:	4b0a      	ldr	r3, [pc, #40]	(2f9bf8 <_ZN14ScriptCommands15ActorFollowPathD0Ev+0x2c>)
  2f9bd0:	4a0a      	ldr	r2, [pc, #40]	(2f9bfc <_ZN14ScriptCommands15ActorFollowPathD0Ev+0x30>)
  2f9bd2:	1c04      	adds	r4, r0, #0
  2f9bd4:	447b      	add	r3, pc
  2f9bd6:	589a      	ldr	r2, [r3, r2]
  2f9bd8:	3208      	adds	r2, #8
  2f9bda:	6002      	str	r2, [r0, #0]
  2f9bdc:	4a08      	ldr	r2, [pc, #32]	(2f9c00 <_ZN14ScriptCommands15ActorFollowPathD0Ev+0x34>)
  2f9bde:	589a      	ldr	r2, [r3, r2]
  2f9be0:	3208      	adds	r2, #8
  2f9be2:	6082      	str	r2, [r0, #8]
  2f9be4:	6940      	ldr	r0, [r0, #20]
  2f9be6:	2800      	cmp	r0, #0
  2f9be8:	d001      	beq.n	2f9bee <_ZN14ScriptCommands15ActorFollowPathD0Ev+0x22>
  2f9bea:	f787 fc15 	bl	281418 <_ZdaPv>
  2f9bee:	1c20      	adds	r0, r4, #0
  2f9bf0:	f787 fc18 	bl	281424 <_ZdlPv>
  2f9bf4:	1c20      	adds	r0, r4, #0
  2f9bf6:	bd10      	pop	{r4, pc}
  2f9bf8:	00379fb0 	.word	0x00379fb0
  2f9bfc:	00002734 	.word	0x00002734
  2f9c00:	000024d0 	.word	0x000024d0
