/* _ZN14ScriptCommands13ObjectPlaySFXD1Ev
 * ScriptCommands::ObjectPlaySFX::~ObjectPlaySFX()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68033
 * Address: 0x002f0bb9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68033
 * Status: analysis listing
 */

002f0bb8 <_ZN14ScriptCommands13ObjectPlaySFXD1Ev>:
  2f0bb8:	b510      	push	{r4, lr}
  2f0bba:	4b09      	ldr	r3, [pc, #36]	(2f0be0 <_ZN14ScriptCommands13ObjectPlaySFXD1Ev+0x28>)
  2f0bbc:	4a09      	ldr	r2, [pc, #36]	(2f0be4 <_ZN14ScriptCommands13ObjectPlaySFXD1Ev+0x2c>)
  2f0bbe:	1c04      	adds	r4, r0, #0
  2f0bc0:	447b      	add	r3, pc
  2f0bc2:	589a      	ldr	r2, [r3, r2]
  2f0bc4:	3208      	adds	r2, #8
  2f0bc6:	6002      	str	r2, [r0, #0]
  2f0bc8:	4a07      	ldr	r2, [pc, #28]	(2f0be8 <_ZN14ScriptCommands13ObjectPlaySFXD1Ev+0x30>)
  2f0bca:	589a      	ldr	r2, [r3, r2]
  2f0bcc:	3208      	adds	r2, #8
  2f0bce:	6082      	str	r2, [r0, #8]
  2f0bd0:	6980      	ldr	r0, [r0, #24]
  2f0bd2:	2800      	cmp	r0, #0
  2f0bd4:	d001      	beq.n	2f0bda <_ZN14ScriptCommands13ObjectPlaySFXD1Ev+0x22>
  2f0bd6:	f790 fc1f 	bl	281418 <_ZdaPv>
  2f0bda:	1c20      	adds	r0, r4, #0
  2f0bdc:	bd10      	pop	{r4, pc}
  2f0bde:	46c0      	nop			(mov r8, r8)
  2f0be0:	00382fc4 	.word	0x00382fc4
  2f0be4:	000026f8 	.word	0x000026f8
  2f0be8:	00001a8c 	.word	0x00001a8c
