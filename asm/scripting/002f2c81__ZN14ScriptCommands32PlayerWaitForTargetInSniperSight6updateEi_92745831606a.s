/* _ZN14ScriptCommands32PlayerWaitForTargetInSniperSight6updateEi
 * ScriptCommands::PlayerWaitForTargetInSniperSight::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61229
 * Address: 0x002f2c81  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61229
 * Status: analysis listing
 */

002f2c80 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSight6updateEi>:
  2f2c80:	b570      	push	{r4, r5, r6, lr}
  2f2c82:	4b0d      	ldr	r3, [pc, #52]	(2f2cb8 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSight6updateEi+0x38>)
  2f2c84:	4a0d      	ldr	r2, [pc, #52]	(2f2cbc <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSight6updateEi+0x3c>)
  2f2c86:	6985      	ldr	r5, [r0, #24]
  2f2c88:	447b      	add	r3, pc
  2f2c8a:	589b      	ldr	r3, [r3, r2]
  2f2c8c:	1c04      	adds	r4, r0, #0
  2f2c8e:	6818      	ldr	r0, [r3, #0]
  2f2c90:	f037 fda2 	bl	32a7d8 <_ZN6Player22getTargetInSniperScopeEv>
  2f2c94:	2300      	movs	r3, #0
  2f2c96:	4285      	cmp	r5, r0
  2f2c98:	d001      	beq.n	2f2c9e <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSight6updateEi+0x1e>
  2f2c9a:	1c18      	adds	r0, r3, #0
  2f2c9c:	bd70      	pop	{r4, r5, r6, pc}
  2f2c9e:	2101      	movs	r1, #1
  2f2ca0:	69a0      	ldr	r0, [r4, #24]
  2f2ca2:	4249      	negs	r1, r1
  2f2ca4:	f7af f814 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2f2ca8:	69a0      	ldr	r0, [r4, #24]
  2f2caa:	2100      	movs	r1, #0
  2f2cac:	2201      	movs	r2, #1
  2f2cae:	f7c3 fe45 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2f2cb2:	2301      	movs	r3, #1
  2f2cb4:	e7f1      	b.n	2f2c9a <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSight6updateEi+0x1a>
  2f2cb6:	46c0      	nop			(mov r8, r8)
  2f2cb8:	00380efc 	.word	0x00380efc
  2f2cbc:	00002844 	.word	0x00002844
