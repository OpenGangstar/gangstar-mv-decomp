/* _ZN14ScriptCommands18ActorUnequipWeapon6createEP6Script
 * ScriptCommands::ActorUnequipWeapon::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59313
 * Address: 0x002faa1d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59313
 * Status: analysis listing
 */

002faa1c <_ZN14ScriptCommands18ActorUnequipWeapon6createEP6Script>:
  2faa1c:	b570      	push	{r4, r5, r6, lr}
  2faa1e:	4b08      	ldr	r3, [pc, #32]	(2faa40 <_ZN14ScriptCommands18ActorUnequipWeapon6createEP6Script+0x24>)
  2faa20:	4908      	ldr	r1, [pc, #32]	(2faa44 <_ZN14ScriptCommands18ActorUnequipWeapon6createEP6Script+0x28>)
  2faa22:	1c05      	adds	r5, r0, #0
  2faa24:	447b      	add	r3, pc
  2faa26:	1859      	adds	r1, r3, r1
  2faa28:	4a07      	ldr	r2, [pc, #28]	(2faa48 <_ZN14ScriptCommands18ActorUnequipWeapon6createEP6Script+0x2c>)
  2faa2a:	2018      	movs	r0, #24
  2faa2c:	2301      	movs	r3, #1
  2faa2e:	f786 fd77 	bl	281520 <_Z11CustomAllocjPKcii>
  2faa32:	1c29      	adds	r1, r5, #0
  2faa34:	1c04      	adds	r4, r0, #0
  2faa36:	f7ee fc69 	bl	2e930c <_ZN14ScriptCommands18ActorUnequipWeaponC1EP6Script>
  2faa3a:	1c20      	adds	r0, r4, #0
  2faa3c:	bd70      	pop	{r4, r5, r6, pc}
  2faa3e:	46c0      	nop			(mov r8, r8)
  2faa40:	00379160 	.word	0x00379160
  2faa44:	fff48c28 	.word	0xfff48c28
  2faa48:	00000782 	.word	0x00000782
