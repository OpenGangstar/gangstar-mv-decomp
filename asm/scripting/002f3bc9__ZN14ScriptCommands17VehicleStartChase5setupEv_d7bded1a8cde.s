/* _ZN14ScriptCommands17VehicleStartChase5setupEv
 * ScriptCommands::VehicleStartChase::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47875
 * Address: 0x002f3bc9  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47875
 * Status: analysis listing
 */

002f3bc8 <_ZN14ScriptCommands17VehicleStartChase5setupEv>:
  2f3bc8:	b570      	push	{r4, r5, r6, lr}
  2f3bca:	1c05      	adds	r5, r0, #0
  2f3bcc:	6969      	ldr	r1, [r5, #20]
  2f3bce:	6840      	ldr	r0, [r0, #4]
  2f3bd0:	f7f4 f952 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3bd4:	1c04      	adds	r4, r0, #0
  2f3bd6:	f018 fc4b 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  2f3bda:	2800      	cmp	r0, #0
  2f3bdc:	d11a      	bne.n	2f3c14 <_ZN14ScriptCommands17VehicleStartChase5setupEv+0x4c>
  2f3bde:	4e0e      	ldr	r6, [pc, #56]	(2f3c18 <_ZN14ScriptCommands17VehicleStartChase5setupEv+0x50>)
  2f3be0:	59a3      	ldr	r3, [r4, r6]
  2f3be2:	2b00      	cmp	r3, #0
  2f3be4:	d016      	beq.n	2f3c14 <_ZN14ScriptCommands17VehicleStartChase5setupEv+0x4c>
  2f3be6:	4b0d      	ldr	r3, [pc, #52]	(2f3c1c <_ZN14ScriptCommands17VehicleStartChase5setupEv+0x54>)
  2f3be8:	5ce3      	ldrb	r3, [r4, r3]
  2f3bea:	2b00      	cmp	r3, #0
  2f3bec:	d012      	beq.n	2f3c14 <_ZN14ScriptCommands17VehicleStartChase5setupEv+0x4c>
  2f3bee:	69e9      	ldr	r1, [r5, #28]
  2f3bf0:	6868      	ldr	r0, [r5, #4]
  2f3bf2:	f7f4 f941 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3bf6:	6823      	ldr	r3, [r4, #0]
  2f3bf8:	59a1      	ldr	r1, [r4, r6]
  2f3bfa:	1c20      	adds	r0, r4, #0
  2f3bfc:	6a5b      	ldr	r3, [r3, #36]
  2f3bfe:	4798      	blx	r3
  2f3c00:	6823      	ldr	r3, [r4, #0]
  2f3c02:	1c20      	adds	r0, r4, #0
  2f3c04:	2160      	movs	r1, #96
  2f3c06:	6b9b      	ldr	r3, [r3, #56]
  2f3c08:	2201      	movs	r2, #1
  2f3c0a:	4798      	blx	r3
  2f3c0c:	1c20      	adds	r0, r4, #0
  2f3c0e:	2101      	movs	r1, #1
  2f3c10:	f01b fea0 	bl	30f954 <_ZN9Character18setDriveRecklesslyEb>
  2f3c14:	bd70      	pop	{r4, r5, r6, pc}
  2f3c16:	46c0      	nop			(mov r8, r8)
  2f3c18:	0000064c 	.word	0x0000064c
  2f3c1c:	00000451 	.word	0x00000451
