/* _ZN14ScriptCommands21ActorEquipMeleeWeapon5setupEv
 * ScriptCommands::ActorEquipMeleeWeapon::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69913
 * Address: 0x002f3e81  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69913
 * Status: analysis listing
 */

002f3e80 <_ZN14ScriptCommands21ActorEquipMeleeWeapon5setupEv>:
  2f3e80:	b570      	push	{r4, r5, r6, lr}
  2f3e82:	1c03      	adds	r3, r0, #0
  2f3e84:	6959      	ldr	r1, [r3, #20]
  2f3e86:	6840      	ldr	r0, [r0, #4]
  2f3e88:	f7f3 fff6 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3e8c:	1c04      	adds	r4, r0, #0
  2f3e8e:	f018 fadf 	bl	30c450 <_ZNK9Character8isPlayerEv>
  2f3e92:	2800      	cmp	r0, #0
  2f3e94:	d007      	beq.n	2f3ea6 <_ZN14ScriptCommands21ActorEquipMeleeWeapon5setupEv+0x26>
  2f3e96:	1f20      	subs	r0, r4, #4
  2f3e98:	1e63      	subs	r3, r4, #1
  2f3e9a:	419c      	sbcs	r4, r3
  2f3e9c:	4264      	negs	r4, r4
  2f3e9e:	4020      	ands	r0, r4
  2f3ea0:	f033 fd9a 	bl	3279d8 <_ZN6Player20equipBestMeleeWeaponEv>
  2f3ea4:	bd70      	pop	{r4, r5, r6, pc}
  2f3ea6:	4d08      	ldr	r5, [pc, #32]	(2f3ec8 <_ZN14ScriptCommands21ActorEquipMeleeWeapon5setupEv+0x48>)
  2f3ea8:	5960      	ldr	r0, [r4, r5]
  2f3eaa:	f7d3 fd0b 	bl	2c78c4 <_ZN13WeaponManager13isMeleeWeaponEi>
  2f3eae:	2800      	cmp	r0, #0
  2f3eb0:	d104      	bne.n	2f3ebc <_ZN14ScriptCommands21ActorEquipMeleeWeapon5setupEv+0x3c>
  2f3eb2:	1c20      	adds	r0, r4, #0
  2f3eb4:	2101      	movs	r1, #1
  2f3eb6:	f023 fb11 	bl	3174dc <_ZN9Character12changeWeaponEi>
  2f3eba:	e7f3      	b.n	2f3ea4 <_ZN14ScriptCommands21ActorEquipMeleeWeapon5setupEv+0x24>
  2f3ebc:	5961      	ldr	r1, [r4, r5]
  2f3ebe:	1c20      	adds	r0, r4, #0
  2f3ec0:	f023 fb0c 	bl	3174dc <_ZN9Character12changeWeaponEi>
  2f3ec4:	e7ee      	b.n	2f3ea4 <_ZN14ScriptCommands21ActorEquipMeleeWeapon5setupEv+0x24>
  2f3ec6:	46c0      	nop			(mov r8, r8)
  2f3ec8:	000006b4 	.word	0x000006b4
