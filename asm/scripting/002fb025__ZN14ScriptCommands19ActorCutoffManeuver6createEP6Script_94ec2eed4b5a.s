/* _ZN14ScriptCommands19ActorCutoffManeuver6createEP6Script
 * ScriptCommands::ActorCutoffManeuver::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46037
 * Address: 0x002fb025  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46037
 * Status: analysis listing
 */

002fb024 <_ZN14ScriptCommands19ActorCutoffManeuver6createEP6Script>:
  2fb024:	b570      	push	{r4, r5, r6, lr}
  2fb026:	4b08      	ldr	r3, [pc, #32]	(2fb048 <_ZN14ScriptCommands19ActorCutoffManeuver6createEP6Script+0x24>)
  2fb028:	4908      	ldr	r1, [pc, #32]	(2fb04c <_ZN14ScriptCommands19ActorCutoffManeuver6createEP6Script+0x28>)
  2fb02a:	2283      	movs	r2, #131
  2fb02c:	447b      	add	r3, pc
  2fb02e:	1c05      	adds	r5, r0, #0
  2fb030:	1859      	adds	r1, r3, r1
  2fb032:	00d2      	lsls	r2, r2, #3
  2fb034:	2018      	movs	r0, #24
  2fb036:	2301      	movs	r3, #1
  2fb038:	f786 fa72 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb03c:	1c29      	adds	r1, r5, #0
  2fb03e:	1c04      	adds	r4, r0, #0
  2fb040:	f7ed fc96 	bl	2e8970 <_ZN14ScriptCommands19ActorCutoffManeuverC1EP6Script>
  2fb044:	1c20      	adds	r0, r4, #0
  2fb046:	bd70      	pop	{r4, r5, r6, pc}
  2fb048:	00378b58 	.word	0x00378b58
  2fb04c:	fff48c28 	.word	0xfff48c28
