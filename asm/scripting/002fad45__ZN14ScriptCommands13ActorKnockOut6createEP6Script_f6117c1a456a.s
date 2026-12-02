/* _ZN14ScriptCommands13ActorKnockOut6createEP6Script
 * ScriptCommands::ActorKnockOut::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52565
 * Address: 0x002fad45  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52565
 * Status: analysis listing
 */

002fad44 <_ZN14ScriptCommands13ActorKnockOut6createEP6Script>:
  2fad44:	b570      	push	{r4, r5, r6, lr}
  2fad46:	4b08      	ldr	r3, [pc, #32]	(2fad68 <_ZN14ScriptCommands13ActorKnockOut6createEP6Script+0x24>)
  2fad48:	4908      	ldr	r1, [pc, #32]	(2fad6c <_ZN14ScriptCommands13ActorKnockOut6createEP6Script+0x28>)
  2fad4a:	22cc      	movs	r2, #204
  2fad4c:	447b      	add	r3, pc
  2fad4e:	1c05      	adds	r5, r0, #0
  2fad50:	1859      	adds	r1, r3, r1
  2fad52:	00d2      	lsls	r2, r2, #3
  2fad54:	2018      	movs	r0, #24
  2fad56:	2301      	movs	r3, #1
  2fad58:	f786 fbe2 	bl	281520 <_Z11CustomAllocjPKcii>
  2fad5c:	1c29      	adds	r1, r5, #0
  2fad5e:	1c04      	adds	r4, r0, #0
  2fad60:	f7ee f86e 	bl	2e8e40 <_ZN14ScriptCommands13ActorKnockOutC1EP6Script>
  2fad64:	1c20      	adds	r0, r4, #0
  2fad66:	bd70      	pop	{r4, r5, r6, pc}
  2fad68:	00378e38 	.word	0x00378e38
  2fad6c:	fff48c28 	.word	0xfff48c28
