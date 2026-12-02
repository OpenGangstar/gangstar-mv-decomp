/* _ZN14ScriptCommands18ActorUnequipWeaponD1Ev
 * ScriptCommands::ActorUnequipWeapon::~ActorUnequipWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48945
 * Address: 0x002eea61  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48945
 * Status: analysis listing
 */

002eea60 <_ZN14ScriptCommands18ActorUnequipWeaponD1Ev>:
  2eea60:	b510      	push	{r4, lr}
  2eea62:	4b09      	ldr	r3, [pc, #36]	(2eea88 <_ZN14ScriptCommands18ActorUnequipWeaponD1Ev+0x28>)
  2eea64:	4a09      	ldr	r2, [pc, #36]	(2eea8c <_ZN14ScriptCommands18ActorUnequipWeaponD1Ev+0x2c>)
  2eea66:	1c04      	adds	r4, r0, #0
  2eea68:	447b      	add	r3, pc
  2eea6a:	589a      	ldr	r2, [r3, r2]
  2eea6c:	3208      	adds	r2, #8
  2eea6e:	6002      	str	r2, [r0, #0]
  2eea70:	4a07      	ldr	r2, [pc, #28]	(2eea90 <_ZN14ScriptCommands18ActorUnequipWeaponD1Ev+0x30>)
  2eea72:	589a      	ldr	r2, [r3, r2]
  2eea74:	3208      	adds	r2, #8
  2eea76:	6082      	str	r2, [r0, #8]
  2eea78:	6940      	ldr	r0, [r0, #20]
  2eea7a:	2800      	cmp	r0, #0
  2eea7c:	d001      	beq.n	2eea82 <_ZN14ScriptCommands18ActorUnequipWeaponD1Ev+0x22>
  2eea7e:	f792 fccb 	bl	281418 <_ZdaPv>
  2eea82:	1c20      	adds	r0, r4, #0
  2eea84:	bd10      	pop	{r4, pc}
  2eea86:	46c0      	nop			(mov r8, r8)
  2eea88:	0038511c 	.word	0x0038511c
  2eea8c:	00002a3c 	.word	0x00002a3c
  2eea90:	00000b10 	.word	0x00000b10
