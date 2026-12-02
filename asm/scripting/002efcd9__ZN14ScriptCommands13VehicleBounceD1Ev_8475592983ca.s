/* _ZN14ScriptCommands13VehicleBounceD1Ev
 * ScriptCommands::VehicleBounce::~VehicleBounce()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60573
 * Address: 0x002efcd9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60573
 * Status: analysis listing
 */

002efcd8 <_ZN14ScriptCommands13VehicleBounceD1Ev>:
  2efcd8:	b510      	push	{r4, lr}
  2efcda:	4b09      	ldr	r3, [pc, #36]	(2efd00 <_ZN14ScriptCommands13VehicleBounceD1Ev+0x28>)
  2efcdc:	4a09      	ldr	r2, [pc, #36]	(2efd04 <_ZN14ScriptCommands13VehicleBounceD1Ev+0x2c>)
  2efcde:	1c04      	adds	r4, r0, #0
  2efce0:	447b      	add	r3, pc
  2efce2:	589a      	ldr	r2, [r3, r2]
  2efce4:	3208      	adds	r2, #8
  2efce6:	6002      	str	r2, [r0, #0]
  2efce8:	4a07      	ldr	r2, [pc, #28]	(2efd08 <_ZN14ScriptCommands13VehicleBounceD1Ev+0x30>)
  2efcea:	589a      	ldr	r2, [r3, r2]
  2efcec:	3208      	adds	r2, #8
  2efcee:	6082      	str	r2, [r0, #8]
  2efcf0:	69c0      	ldr	r0, [r0, #28]
  2efcf2:	2800      	cmp	r0, #0
  2efcf4:	d001      	beq.n	2efcfa <_ZN14ScriptCommands13VehicleBounceD1Ev+0x22>
  2efcf6:	f791 fb8f 	bl	281418 <_ZdaPv>
  2efcfa:	1c20      	adds	r0, r4, #0
  2efcfc:	bd10      	pop	{r4, pc}
  2efcfe:	46c0      	nop			(mov r8, r8)
  2efd00:	00383ea4 	.word	0x00383ea4
  2efd04:	0000234c 	.word	0x0000234c
  2efd08:	00001e6c 	.word	0x00001e6c
