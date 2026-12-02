/* _ZN14ScriptCommands15VehicleSetSpeed5setupEv
 * ScriptCommands::VehicleSetSpeed::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70141
 * Address: 0x002f1c3d  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70141
 * Status: analysis listing
 */

002f1c3c <_ZN14ScriptCommands15VehicleSetSpeed5setupEv>:
  2f1c3c:	b570      	push	{r4, r5, r6, lr}
  2f1c3e:	1c05      	adds	r5, r0, #0
  2f1c40:	69a9      	ldr	r1, [r5, #24]
  2f1c42:	6840      	ldr	r0, [r0, #4]
  2f1c44:	f7f6 f918 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1c48:	1c04      	adds	r4, r0, #0
  2f1c4a:	6928      	ldr	r0, [r5, #16]
  2f1c4c:	f78d e8a0 	blx	27ed90 <_stack+0x1fed90>
  2f1c50:	4908      	ldr	r1, [pc, #32]	(2f1c74 <_ZN14ScriptCommands15VehicleSetSpeed5setupEv+0x38>)
  2f1c52:	f78d ea9c 	blx	27f18c <_stack+0x1ff18c>
  2f1c56:	4908      	ldr	r1, [pc, #32]	(2f1c78 <_ZN14ScriptCommands15VehicleSetSpeed5setupEv+0x3c>)
  2f1c58:	f78d ea2c 	blx	27f0b4 <_stack+0x1ff0b4>
  2f1c5c:	23c0      	movs	r3, #192
  2f1c5e:	005b      	lsls	r3, r3, #1
  2f1c60:	58e1      	ldr	r1, [r4, r3]
  2f1c62:	2280      	movs	r2, #128
  2f1c64:	0592      	lsls	r2, r2, #22
  2f1c66:	430a      	orrs	r2, r1
  2f1c68:	50e2      	str	r2, [r4, r3]
  2f1c6a:	23a7      	movs	r3, #167
  2f1c6c:	009b      	lsls	r3, r3, #2
  2f1c6e:	50e0      	str	r0, [r4, r3]
  2f1c70:	bd70      	pop	{r4, r5, r6, pc}
  2f1c72:	46c0      	nop			(mov r8, r8)
  2f1c74:	447a0000 	.word	0x447a0000
  2f1c78:	45610000 	.word	0x45610000
