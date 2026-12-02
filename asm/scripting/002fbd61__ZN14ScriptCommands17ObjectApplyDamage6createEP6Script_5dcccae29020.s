/* _ZN14ScriptCommands17ObjectApplyDamage6createEP6Script
 * ScriptCommands::ObjectApplyDamage::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69911
 * Address: 0x002fbd61  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69911
 * Status: analysis listing
 */

002fbd60 <_ZN14ScriptCommands17ObjectApplyDamage6createEP6Script>:
  2fbd60:	b570      	push	{r4, r5, r6, lr}
  2fbd62:	4b08      	ldr	r3, [pc, #32]	(2fbd84 <_ZN14ScriptCommands17ObjectApplyDamage6createEP6Script+0x24>)
  2fbd64:	4908      	ldr	r1, [pc, #32]	(2fbd88 <_ZN14ScriptCommands17ObjectApplyDamage6createEP6Script+0x28>)
  2fbd66:	1c05      	adds	r5, r0, #0
  2fbd68:	447b      	add	r3, pc
  2fbd6a:	1859      	adds	r1, r3, r1
  2fbd6c:	4a07      	ldr	r2, [pc, #28]	(2fbd8c <_ZN14ScriptCommands17ObjectApplyDamage6createEP6Script+0x2c>)
  2fbd6e:	2020      	movs	r0, #32
  2fbd70:	2301      	movs	r3, #1
  2fbd72:	f785 fbd5 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbd76:	1c29      	adds	r1, r5, #0
  2fbd78:	1c04      	adds	r4, r0, #0
  2fbd7a:	f7ee fb69 	bl	2ea450 <_ZN14ScriptCommands17ObjectApplyDamageC1EP6Script>
  2fbd7e:	1c20      	adds	r0, r4, #0
  2fbd80:	bd70      	pop	{r4, r5, r6, pc}
  2fbd82:	46c0      	nop			(mov r8, r8)
  2fbd84:	00377e1c 	.word	0x00377e1c
  2fbd88:	fff48c28 	.word	0xfff48c28
  2fbd8c:	00000ee1 	.word	0x00000ee1
