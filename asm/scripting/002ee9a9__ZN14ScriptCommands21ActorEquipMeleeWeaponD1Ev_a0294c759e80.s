/* _ZN14ScriptCommands21ActorEquipMeleeWeaponD1Ev
 * ScriptCommands::ActorEquipMeleeWeapon::~ActorEquipMeleeWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70592
 * Address: 0x002ee9a9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70592
 * Status: analysis listing
 */

002ee9a8 <_ZN14ScriptCommands21ActorEquipMeleeWeaponD1Ev>:
  2ee9a8:	b510      	push	{r4, lr}
  2ee9aa:	4b09      	ldr	r3, [pc, #36]	(2ee9d0 <_ZN14ScriptCommands21ActorEquipMeleeWeaponD1Ev+0x28>)
  2ee9ac:	4a09      	ldr	r2, [pc, #36]	(2ee9d4 <_ZN14ScriptCommands21ActorEquipMeleeWeaponD1Ev+0x2c>)
  2ee9ae:	1c04      	adds	r4, r0, #0
  2ee9b0:	447b      	add	r3, pc
  2ee9b2:	589a      	ldr	r2, [r3, r2]
  2ee9b4:	3208      	adds	r2, #8
  2ee9b6:	6002      	str	r2, [r0, #0]
  2ee9b8:	4a07      	ldr	r2, [pc, #28]	(2ee9d8 <_ZN14ScriptCommands21ActorEquipMeleeWeaponD1Ev+0x30>)
  2ee9ba:	589a      	ldr	r2, [r3, r2]
  2ee9bc:	3208      	adds	r2, #8
  2ee9be:	6082      	str	r2, [r0, #8]
  2ee9c0:	6940      	ldr	r0, [r0, #20]
  2ee9c2:	2800      	cmp	r0, #0
  2ee9c4:	d001      	beq.n	2ee9ca <_ZN14ScriptCommands21ActorEquipMeleeWeaponD1Ev+0x22>
  2ee9c6:	f792 fd27 	bl	281418 <_ZdaPv>
  2ee9ca:	1c20      	adds	r0, r4, #0
  2ee9cc:	bd10      	pop	{r4, pc}
  2ee9ce:	46c0      	nop			(mov r8, r8)
  2ee9d0:	003851d4 	.word	0x003851d4
  2ee9d4:	00001cdc 	.word	0x00001cdc
  2ee9d8:	000012b0 	.word	0x000012b0
