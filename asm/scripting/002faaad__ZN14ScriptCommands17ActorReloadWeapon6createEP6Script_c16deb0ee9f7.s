/* _ZN14ScriptCommands17ActorReloadWeapon6createEP6Script
 * ScriptCommands::ActorReloadWeapon::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46432
 * Address: 0x002faaad  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46432
 * Status: analysis listing
 */

002faaac <_ZN14ScriptCommands17ActorReloadWeapon6createEP6Script>:
  2faaac:	b570      	push	{r4, r5, r6, lr}
  2faaae:	4b08      	ldr	r3, [pc, #32]	(2faad0 <_ZN14ScriptCommands17ActorReloadWeapon6createEP6Script+0x24>)
  2faab0:	4908      	ldr	r1, [pc, #32]	(2faad4 <_ZN14ScriptCommands17ActorReloadWeapon6createEP6Script+0x28>)
  2faab2:	1c05      	adds	r5, r0, #0
  2faab4:	447b      	add	r3, pc
  2faab6:	1859      	adds	r1, r3, r1
  2faab8:	4a07      	ldr	r2, [pc, #28]	(2faad8 <_ZN14ScriptCommands17ActorReloadWeapon6createEP6Script+0x2c>)
  2faaba:	2018      	movs	r0, #24
  2faabc:	2301      	movs	r3, #1
  2faabe:	f786 fd2f 	bl	281520 <_Z11CustomAllocjPKcii>
  2faac2:	1c29      	adds	r1, r5, #0
  2faac4:	1c04      	adds	r4, r0, #0
  2faac6:	f7ee fbb5 	bl	2e9234 <_ZN14ScriptCommands17ActorReloadWeaponC1EP6Script>
  2faaca:	1c20      	adds	r0, r4, #0
  2faacc:	bd70      	pop	{r4, r5, r6, pc}
  2faace:	46c0      	nop			(mov r8, r8)
  2faad0:	003790d0 	.word	0x003790d0
  2faad4:	fff48c28 	.word	0xfff48c28
  2faad8:	0000073d 	.word	0x0000073d
