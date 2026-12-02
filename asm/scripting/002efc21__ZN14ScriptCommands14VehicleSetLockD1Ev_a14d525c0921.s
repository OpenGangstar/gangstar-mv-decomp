/* _ZN14ScriptCommands14VehicleSetLockD1Ev
 * ScriptCommands::VehicleSetLock::~VehicleSetLock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64810
 * Address: 0x002efc21  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64810
 * Status: analysis listing
 */

002efc20 <_ZN14ScriptCommands14VehicleSetLockD1Ev>:
  2efc20:	b510      	push	{r4, lr}
  2efc22:	4b09      	ldr	r3, [pc, #36]	(2efc48 <_ZN14ScriptCommands14VehicleSetLockD1Ev+0x28>)
  2efc24:	4a09      	ldr	r2, [pc, #36]	(2efc4c <_ZN14ScriptCommands14VehicleSetLockD1Ev+0x2c>)
  2efc26:	1c04      	adds	r4, r0, #0
  2efc28:	447b      	add	r3, pc
  2efc2a:	589a      	ldr	r2, [r3, r2]
  2efc2c:	3208      	adds	r2, #8
  2efc2e:	6002      	str	r2, [r0, #0]
  2efc30:	4a07      	ldr	r2, [pc, #28]	(2efc50 <_ZN14ScriptCommands14VehicleSetLockD1Ev+0x30>)
  2efc32:	589a      	ldr	r2, [r3, r2]
  2efc34:	3208      	adds	r2, #8
  2efc36:	6082      	str	r2, [r0, #8]
  2efc38:	6980      	ldr	r0, [r0, #24]
  2efc3a:	2800      	cmp	r0, #0
  2efc3c:	d001      	beq.n	2efc42 <_ZN14ScriptCommands14VehicleSetLockD1Ev+0x22>
  2efc3e:	f791 fbeb 	bl	281418 <_ZdaPv>
  2efc42:	1c20      	adds	r0, r4, #0
  2efc44:	bd10      	pop	{r4, pc}
  2efc46:	46c0      	nop			(mov r8, r8)
  2efc48:	00383f5c 	.word	0x00383f5c
  2efc4c:	00001194 	.word	0x00001194
  2efc50:	000035c4 	.word	0x000035c4
