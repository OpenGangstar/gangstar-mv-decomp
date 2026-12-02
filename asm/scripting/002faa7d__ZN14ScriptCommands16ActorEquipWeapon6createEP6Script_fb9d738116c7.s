/* _ZN14ScriptCommands16ActorEquipWeapon6createEP6Script
 * ScriptCommands::ActorEquipWeapon::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65948
 * Address: 0x002faa7d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65948
 * Status: analysis listing
 */

002faa7c <_ZN14ScriptCommands16ActorEquipWeapon6createEP6Script>:
  2faa7c:	b570      	push	{r4, r5, r6, lr}
  2faa7e:	4b08      	ldr	r3, [pc, #32]	(2faaa0 <_ZN14ScriptCommands16ActorEquipWeapon6createEP6Script+0x24>)
  2faa80:	4908      	ldr	r1, [pc, #32]	(2faaa4 <_ZN14ScriptCommands16ActorEquipWeapon6createEP6Script+0x28>)
  2faa82:	1c05      	adds	r5, r0, #0
  2faa84:	447b      	add	r3, pc
  2faa86:	1859      	adds	r1, r3, r1
  2faa88:	4a07      	ldr	r2, [pc, #28]	(2faaa8 <_ZN14ScriptCommands16ActorEquipWeapon6createEP6Script+0x2c>)
  2faa8a:	2018      	movs	r0, #24
  2faa8c:	2301      	movs	r3, #1
  2faa8e:	f786 fd47 	bl	281520 <_Z11CustomAllocjPKcii>
  2faa92:	1c29      	adds	r1, r5, #0
  2faa94:	1c04      	adds	r4, r0, #0
  2faa96:	f7ee fbf1 	bl	2e927c <_ZN14ScriptCommands16ActorEquipWeaponC1EP6Script>
  2faa9a:	1c20      	adds	r0, r4, #0
  2faa9c:	bd70      	pop	{r4, r5, r6, pc}
  2faa9e:	46c0      	nop			(mov r8, r8)
  2faaa0:	00379100 	.word	0x00379100
  2faaa4:	fff48c28 	.word	0xfff48c28
  2faaa8:	0000074f 	.word	0x0000074f
