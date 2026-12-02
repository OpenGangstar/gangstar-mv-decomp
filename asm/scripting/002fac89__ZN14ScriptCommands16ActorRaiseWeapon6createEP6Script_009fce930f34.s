/* _ZN14ScriptCommands16ActorRaiseWeapon6createEP6Script
 * ScriptCommands::ActorRaiseWeapon::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70061
 * Address: 0x002fac89  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70061
 * Status: analysis listing
 */

002fac88 <_ZN14ScriptCommands16ActorRaiseWeapon6createEP6Script>:
  2fac88:	b570      	push	{r4, r5, r6, lr}
  2fac8a:	4b08      	ldr	r3, [pc, #32]	(2facac <_ZN14ScriptCommands16ActorRaiseWeapon6createEP6Script+0x24>)
  2fac8c:	4908      	ldr	r1, [pc, #32]	(2facb0 <_ZN14ScriptCommands16ActorRaiseWeapon6createEP6Script+0x28>)
  2fac8e:	1c05      	adds	r5, r0, #0
  2fac90:	447b      	add	r3, pc
  2fac92:	1859      	adds	r1, r3, r1
  2fac94:	4a07      	ldr	r2, [pc, #28]	(2facb4 <_ZN14ScriptCommands16ActorRaiseWeapon6createEP6Script+0x2c>)
  2fac96:	2018      	movs	r0, #24
  2fac98:	2301      	movs	r3, #1
  2fac9a:	f786 fc41 	bl	281520 <_Z11CustomAllocjPKcii>
  2fac9e:	1c29      	adds	r1, r5, #0
  2faca0:	1c04      	adds	r4, r0, #0
  2faca2:	f7ee f95f 	bl	2e8f64 <_ZN14ScriptCommands16ActorRaiseWeaponC1EP6Script>
  2faca6:	1c20      	adds	r0, r4, #0
  2faca8:	bd70      	pop	{r4, r5, r6, pc}
  2facaa:	46c0      	nop			(mov r8, r8)
  2facac:	00378ef4 	.word	0x00378ef4
  2facb0:	fff48c28 	.word	0xfff48c28
  2facb4:	000006a7 	.word	0x000006a7
