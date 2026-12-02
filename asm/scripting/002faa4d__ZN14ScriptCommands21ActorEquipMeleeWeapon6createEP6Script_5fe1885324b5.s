/* _ZN14ScriptCommands21ActorEquipMeleeWeapon6createEP6Script
 * ScriptCommands::ActorEquipMeleeWeapon::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48118
 * Address: 0x002faa4d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48118
 * Status: analysis listing
 */

002faa4c <_ZN14ScriptCommands21ActorEquipMeleeWeapon6createEP6Script>:
  2faa4c:	b570      	push	{r4, r5, r6, lr}
  2faa4e:	4b08      	ldr	r3, [pc, #32]	(2faa70 <_ZN14ScriptCommands21ActorEquipMeleeWeapon6createEP6Script+0x24>)
  2faa50:	4908      	ldr	r1, [pc, #32]	(2faa74 <_ZN14ScriptCommands21ActorEquipMeleeWeapon6createEP6Script+0x28>)
  2faa52:	1c05      	adds	r5, r0, #0
  2faa54:	447b      	add	r3, pc
  2faa56:	1859      	adds	r1, r3, r1
  2faa58:	4a07      	ldr	r2, [pc, #28]	(2faa78 <_ZN14ScriptCommands21ActorEquipMeleeWeapon6createEP6Script+0x2c>)
  2faa5a:	2018      	movs	r0, #24
  2faa5c:	2301      	movs	r3, #1
  2faa5e:	f786 fd5f 	bl	281520 <_Z11CustomAllocjPKcii>
  2faa62:	1c29      	adds	r1, r5, #0
  2faa64:	1c04      	adds	r4, r0, #0
  2faa66:	f7ee fc2d 	bl	2e92c4 <_ZN14ScriptCommands21ActorEquipMeleeWeaponC1EP6Script>
  2faa6a:	1c20      	adds	r0, r4, #0
  2faa6c:	bd70      	pop	{r4, r5, r6, pc}
  2faa6e:	46c0      	nop			(mov r8, r8)
  2faa70:	00379130 	.word	0x00379130
  2faa74:	fff48c28 	.word	0xfff48c28
  2faa78:	00000765 	.word	0x00000765
