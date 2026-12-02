/* _ZN14ScriptCommands14ActorSetWeapon6createEP6Script
 * ScriptCommands::ActorSetWeapon::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64434
 * Address: 0x002faeb9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64434
 * Status: analysis listing
 */

002faeb8 <_ZN14ScriptCommands14ActorSetWeapon6createEP6Script>:
  2faeb8:	b570      	push	{r4, r5, r6, lr}
  2faeba:	4b08      	ldr	r3, [pc, #32]	(2faedc <_ZN14ScriptCommands14ActorSetWeapon6createEP6Script+0x24>)
  2faebc:	4908      	ldr	r1, [pc, #32]	(2faee0 <_ZN14ScriptCommands14ActorSetWeapon6createEP6Script+0x28>)
  2faebe:	2298      	movs	r2, #152
  2faec0:	447b      	add	r3, pc
  2faec2:	1c05      	adds	r5, r0, #0
  2faec4:	1859      	adds	r1, r3, r1
  2faec6:	00d2      	lsls	r2, r2, #3
  2faec8:	2024      	movs	r0, #36
  2faeca:	2301      	movs	r3, #1
  2faecc:	f786 fb28 	bl	281520 <_Z11CustomAllocjPKcii>
  2faed0:	1c29      	adds	r1, r5, #0
  2faed2:	1c04      	adds	r4, r0, #0
  2faed4:	f7ed fe6c 	bl	2e8bb0 <_ZN14ScriptCommands14ActorSetWeaponC1EP6Script>
  2faed8:	1c20      	adds	r0, r4, #0
  2faeda:	bd70      	pop	{r4, r5, r6, pc}
  2faedc:	00378cc4 	.word	0x00378cc4
  2faee0:	fff48c28 	.word	0xfff48c28
