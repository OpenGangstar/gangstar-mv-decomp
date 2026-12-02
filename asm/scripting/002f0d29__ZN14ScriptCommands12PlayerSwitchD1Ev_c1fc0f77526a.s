/* _ZN14ScriptCommands12PlayerSwitchD1Ev
 * ScriptCommands::PlayerSwitch::~PlayerSwitch()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57435
 * Address: 0x002f0d29  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57435
 * Status: analysis listing
 */

002f0d28 <_ZN14ScriptCommands12PlayerSwitchD1Ev>:
  2f0d28:	b510      	push	{r4, lr}
  2f0d2a:	4b09      	ldr	r3, [pc, #36]	(2f0d50 <_ZN14ScriptCommands12PlayerSwitchD1Ev+0x28>)
  2f0d2c:	4a09      	ldr	r2, [pc, #36]	(2f0d54 <_ZN14ScriptCommands12PlayerSwitchD1Ev+0x2c>)
  2f0d2e:	1c04      	adds	r4, r0, #0
  2f0d30:	447b      	add	r3, pc
  2f0d32:	589a      	ldr	r2, [r3, r2]
  2f0d34:	3208      	adds	r2, #8
  2f0d36:	6002      	str	r2, [r0, #0]
  2f0d38:	4a07      	ldr	r2, [pc, #28]	(2f0d58 <_ZN14ScriptCommands12PlayerSwitchD1Ev+0x30>)
  2f0d3a:	589a      	ldr	r2, [r3, r2]
  2f0d3c:	3208      	adds	r2, #8
  2f0d3e:	6082      	str	r2, [r0, #8]
  2f0d40:	6940      	ldr	r0, [r0, #20]
  2f0d42:	2800      	cmp	r0, #0
  2f0d44:	d001      	beq.n	2f0d4a <_ZN14ScriptCommands12PlayerSwitchD1Ev+0x22>
  2f0d46:	f790 fb67 	bl	281418 <_ZdaPv>
  2f0d4a:	1c20      	adds	r0, r4, #0
  2f0d4c:	bd10      	pop	{r4, pc}
  2f0d4e:	46c0      	nop			(mov r8, r8)
  2f0d50:	00382e54 	.word	0x00382e54
  2f0d54:	0000321c 	.word	0x0000321c
  2f0d58:	000031f0 	.word	0x000031f0
