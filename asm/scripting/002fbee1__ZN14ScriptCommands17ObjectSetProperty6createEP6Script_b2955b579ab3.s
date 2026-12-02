/* _ZN14ScriptCommands17ObjectSetProperty6createEP6Script
 * ScriptCommands::ObjectSetProperty::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57509
 * Address: 0x002fbee1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57509
 * Status: analysis listing
 */

002fbee0 <_ZN14ScriptCommands17ObjectSetProperty6createEP6Script>:
  2fbee0:	b570      	push	{r4, r5, r6, lr}
  2fbee2:	4b08      	ldr	r3, [pc, #32]	(2fbf04 <_ZN14ScriptCommands17ObjectSetProperty6createEP6Script+0x24>)
  2fbee4:	4908      	ldr	r1, [pc, #32]	(2fbf08 <_ZN14ScriptCommands17ObjectSetProperty6createEP6Script+0x28>)
  2fbee6:	1c05      	adds	r5, r0, #0
  2fbee8:	447b      	add	r3, pc
  2fbeea:	1859      	adds	r1, r3, r1
  2fbeec:	4a07      	ldr	r2, [pc, #28]	(2fbf0c <_ZN14ScriptCommands17ObjectSetProperty6createEP6Script+0x2c>)
  2fbeee:	2020      	movs	r0, #32
  2fbef0:	2301      	movs	r3, #1
  2fbef2:	f785 fb15 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbef6:	1c29      	adds	r1, r5, #0
  2fbef8:	1c04      	adds	r4, r0, #0
  2fbefa:	f7ee f97f 	bl	2ea1fc <_ZN14ScriptCommands17ObjectSetPropertyC1EP6Script>
  2fbefe:	1c20      	adds	r0, r4, #0
  2fbf00:	bd70      	pop	{r4, r5, r6, pc}
  2fbf02:	46c0      	nop			(mov r8, r8)
  2fbf04:	00377c9c 	.word	0x00377c9c
  2fbf08:	fff48c28 	.word	0xfff48c28
  2fbf0c:	00000e1f 	.word	0x00000e1f
