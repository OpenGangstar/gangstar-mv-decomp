/* _ZN14ScriptCommands32PlayerWaitForTargetInSniperSightD1Ev
 * ScriptCommands::PlayerWaitForTargetInSniperSight::~PlayerWaitForTargetInSniperSight()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56250
 * Address: 0x002f0de1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56250
 * Status: analysis listing
 */

002f0de0 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightD1Ev>:
  2f0de0:	b510      	push	{r4, lr}
  2f0de2:	4b09      	ldr	r3, [pc, #36]	(2f0e08 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightD1Ev+0x28>)
  2f0de4:	4a09      	ldr	r2, [pc, #36]	(2f0e0c <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightD1Ev+0x2c>)
  2f0de6:	1c04      	adds	r4, r0, #0
  2f0de8:	447b      	add	r3, pc
  2f0dea:	589a      	ldr	r2, [r3, r2]
  2f0dec:	3208      	adds	r2, #8
  2f0dee:	6002      	str	r2, [r0, #0]
  2f0df0:	4a07      	ldr	r2, [pc, #28]	(2f0e10 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightD1Ev+0x30>)
  2f0df2:	589a      	ldr	r2, [r3, r2]
  2f0df4:	3208      	adds	r2, #8
  2f0df6:	6082      	str	r2, [r0, #8]
  2f0df8:	6940      	ldr	r0, [r0, #20]
  2f0dfa:	2800      	cmp	r0, #0
  2f0dfc:	d001      	beq.n	2f0e02 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightD1Ev+0x22>
  2f0dfe:	f790 fb0b 	bl	281418 <_ZdaPv>
  2f0e02:	1c20      	adds	r0, r4, #0
  2f0e04:	bd10      	pop	{r4, pc}
  2f0e06:	46c0      	nop			(mov r8, r8)
  2f0e08:	00382d9c 	.word	0x00382d9c
  2f0e0c:	00000f20 	.word	0x00000f20
  2f0e10:	0000064c 	.word	0x0000064c
