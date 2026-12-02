/* _ZN14ScriptCommands17ActorBumpManeuver6createEP6Script
 * ScriptCommands::ActorBumpManeuver::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49802
 * Address: 0x002faff9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49802
 * Status: analysis listing
 */

002faff8 <_ZN14ScriptCommands17ActorBumpManeuver6createEP6Script>:
  2faff8:	b570      	push	{r4, r5, r6, lr}
  2faffa:	4b08      	ldr	r3, [pc, #32]	(2fb01c <_ZN14ScriptCommands17ActorBumpManeuver6createEP6Script+0x24>)
  2faffc:	4908      	ldr	r1, [pc, #32]	(2fb020 <_ZN14ScriptCommands17ActorBumpManeuver6createEP6Script+0x28>)
  2faffe:	2285      	movs	r2, #133
  2fb000:	447b      	add	r3, pc
  2fb002:	1c05      	adds	r5, r0, #0
  2fb004:	1859      	adds	r1, r3, r1
  2fb006:	00d2      	lsls	r2, r2, #3
  2fb008:	2018      	movs	r0, #24
  2fb00a:	2301      	movs	r3, #1
  2fb00c:	f786 fa88 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb010:	1c29      	adds	r1, r5, #0
  2fb012:	1c04      	adds	r4, r0, #0
  2fb014:	f7ed fcd0 	bl	2e89b8 <_ZN14ScriptCommands17ActorBumpManeuverC1EP6Script>
  2fb018:	1c20      	adds	r0, r4, #0
  2fb01a:	bd70      	pop	{r4, r5, r6, pc}
  2fb01c:	00378b84 	.word	0x00378b84
  2fb020:	fff48c28 	.word	0xfff48c28
