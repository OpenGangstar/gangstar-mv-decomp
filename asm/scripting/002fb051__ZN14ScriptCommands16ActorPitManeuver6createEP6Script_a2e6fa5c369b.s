/* _ZN14ScriptCommands16ActorPitManeuver6createEP6Script
 * ScriptCommands::ActorPitManeuver::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61552
 * Address: 0x002fb051  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61552
 * Status: analysis listing
 */

002fb050 <_ZN14ScriptCommands16ActorPitManeuver6createEP6Script>:
  2fb050:	b570      	push	{r4, r5, r6, lr}
  2fb052:	4b08      	ldr	r3, [pc, #32]	(2fb074 <_ZN14ScriptCommands16ActorPitManeuver6createEP6Script+0x24>)
  2fb054:	4908      	ldr	r1, [pc, #32]	(2fb078 <_ZN14ScriptCommands16ActorPitManeuver6createEP6Script+0x28>)
  2fb056:	2281      	movs	r2, #129
  2fb058:	447b      	add	r3, pc
  2fb05a:	1c05      	adds	r5, r0, #0
  2fb05c:	1859      	adds	r1, r3, r1
  2fb05e:	00d2      	lsls	r2, r2, #3
  2fb060:	2018      	movs	r0, #24
  2fb062:	2301      	movs	r3, #1
  2fb064:	f786 fa5c 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb068:	1c29      	adds	r1, r5, #0
  2fb06a:	1c04      	adds	r4, r0, #0
  2fb06c:	f7ed fc5c 	bl	2e8928 <_ZN14ScriptCommands16ActorPitManeuverC1EP6Script>
  2fb070:	1c20      	adds	r0, r4, #0
  2fb072:	bd70      	pop	{r4, r5, r6, pc}
  2fb074:	00378b2c 	.word	0x00378b2c
  2fb078:	fff48c28 	.word	0xfff48c28
