/* _ZN14ScriptCommands9ActorDown6createEP6Script
 * ScriptCommands::ActorDown::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52491
 * Address: 0x002fad15  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52491
 * Status: analysis listing
 */

002fad14 <_ZN14ScriptCommands9ActorDown6createEP6Script>:
  2fad14:	b570      	push	{r4, r5, r6, lr}
  2fad16:	4b08      	ldr	r3, [pc, #32]	(2fad38 <_ZN14ScriptCommands9ActorDown6createEP6Script+0x24>)
  2fad18:	4908      	ldr	r1, [pc, #32]	(2fad3c <_ZN14ScriptCommands9ActorDown6createEP6Script+0x28>)
  2fad1a:	1c05      	adds	r5, r0, #0
  2fad1c:	447b      	add	r3, pc
  2fad1e:	1859      	adds	r1, r3, r1
  2fad20:	4a07      	ldr	r2, [pc, #28]	(2fad40 <_ZN14ScriptCommands9ActorDown6createEP6Script+0x2c>)
  2fad22:	2018      	movs	r0, #24
  2fad24:	2301      	movs	r3, #1
  2fad26:	f786 fbfb 	bl	281520 <_Z11CustomAllocjPKcii>
  2fad2a:	1c29      	adds	r1, r5, #0
  2fad2c:	1c04      	adds	r4, r0, #0
  2fad2e:	f7ee f8ad 	bl	2e8e8c <_ZN14ScriptCommands9ActorDownC1EP6Script>
  2fad32:	1c20      	adds	r0, r4, #0
  2fad34:	bd70      	pop	{r4, r5, r6, pc}
  2fad36:	46c0      	nop			(mov r8, r8)
  2fad38:	00378e68 	.word	0x00378e68
  2fad3c:	fff48c28 	.word	0xfff48c28
  2fad40:	00000671 	.word	0x00000671
