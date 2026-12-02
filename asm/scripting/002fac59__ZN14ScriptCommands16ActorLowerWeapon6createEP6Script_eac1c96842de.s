/* _ZN14ScriptCommands16ActorLowerWeapon6createEP6Script
 * ScriptCommands::ActorLowerWeapon::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61477
 * Address: 0x002fac59  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61477
 * Status: analysis listing
 */

002fac58 <_ZN14ScriptCommands16ActorLowerWeapon6createEP6Script>:
  2fac58:	b570      	push	{r4, r5, r6, lr}
  2fac5a:	4b08      	ldr	r3, [pc, #32]	(2fac7c <_ZN14ScriptCommands16ActorLowerWeapon6createEP6Script+0x24>)
  2fac5c:	4908      	ldr	r1, [pc, #32]	(2fac80 <_ZN14ScriptCommands16ActorLowerWeapon6createEP6Script+0x28>)
  2fac5e:	1c05      	adds	r5, r0, #0
  2fac60:	447b      	add	r3, pc
  2fac62:	1859      	adds	r1, r3, r1
  2fac64:	4a07      	ldr	r2, [pc, #28]	(2fac84 <_ZN14ScriptCommands16ActorLowerWeapon6createEP6Script+0x2c>)
  2fac66:	2018      	movs	r0, #24
  2fac68:	2301      	movs	r3, #1
  2fac6a:	f786 fc59 	bl	281520 <_Z11CustomAllocjPKcii>
  2fac6e:	1c29      	adds	r1, r5, #0
  2fac70:	1c04      	adds	r4, r0, #0
  2fac72:	f7ee f99b 	bl	2e8fac <_ZN14ScriptCommands16ActorLowerWeaponC1EP6Script>
  2fac76:	1c20      	adds	r0, r4, #0
  2fac78:	bd70      	pop	{r4, r5, r6, pc}
  2fac7a:	46c0      	nop			(mov r8, r8)
  2fac7c:	00378f24 	.word	0x00378f24
  2fac80:	fff48c28 	.word	0xfff48c28
  2fac84:	000006b6 	.word	0x000006b6
