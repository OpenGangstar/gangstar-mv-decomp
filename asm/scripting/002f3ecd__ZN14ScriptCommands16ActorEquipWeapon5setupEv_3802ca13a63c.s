/* _ZN14ScriptCommands16ActorEquipWeapon5setupEv
 * ScriptCommands::ActorEquipWeapon::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48881
 * Address: 0x002f3ecd  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48881
 * Status: analysis listing
 */

002f3ecc <_ZN14ScriptCommands16ActorEquipWeapon5setupEv>:
  2f3ecc:	b510      	push	{r4, lr}
  2f3ece:	1c03      	adds	r3, r0, #0
  2f3ed0:	6959      	ldr	r1, [r3, #20]
  2f3ed2:	6840      	ldr	r0, [r0, #4]
  2f3ed4:	f7f3 ffd0 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3ed8:	1c04      	adds	r4, r0, #0
  2f3eda:	f018 fab9 	bl	30c450 <_ZNK9Character8isPlayerEv>
  2f3ede:	2800      	cmp	r0, #0
  2f3ee0:	d007      	beq.n	2f3ef2 <_ZN14ScriptCommands16ActorEquipWeapon5setupEv+0x26>
  2f3ee2:	1f20      	subs	r0, r4, #4
  2f3ee4:	1e63      	subs	r3, r4, #1
  2f3ee6:	419c      	sbcs	r4, r3
  2f3ee8:	4264      	negs	r4, r4
  2f3eea:	4020      	ands	r0, r4
  2f3eec:	f033 fd8c 	bl	327a08 <_ZN6Player15equipBestWeaponEv>
  2f3ef0:	bd10      	pop	{r4, pc}
  2f3ef2:	4b03      	ldr	r3, [pc, #12]	(2f3f00 <_ZN14ScriptCommands16ActorEquipWeapon5setupEv+0x34>)
  2f3ef4:	1c20      	adds	r0, r4, #0
  2f3ef6:	58e1      	ldr	r1, [r4, r3]
  2f3ef8:	f023 faf0 	bl	3174dc <_ZN9Character12changeWeaponEi>
  2f3efc:	e7f8      	b.n	2f3ef0 <_ZN14ScriptCommands16ActorEquipWeapon5setupEv+0x24>
  2f3efe:	46c0      	nop			(mov r8, r8)
  2f3f00:	000006b4 	.word	0x000006b4
