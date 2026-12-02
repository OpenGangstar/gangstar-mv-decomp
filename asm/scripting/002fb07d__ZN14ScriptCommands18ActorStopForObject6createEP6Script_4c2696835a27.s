/* _ZN14ScriptCommands18ActorStopForObject6createEP6Script
 * ScriptCommands::ActorStopForObject::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67593
 * Address: 0x002fb07d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67593
 * Status: analysis listing
 */

002fb07c <_ZN14ScriptCommands18ActorStopForObject6createEP6Script>:
  2fb07c:	b570      	push	{r4, r5, r6, lr}
  2fb07e:	4b08      	ldr	r3, [pc, #32]	(2fb0a0 <_ZN14ScriptCommands18ActorStopForObject6createEP6Script+0x24>)
  2fb080:	4908      	ldr	r1, [pc, #32]	(2fb0a4 <_ZN14ScriptCommands18ActorStopForObject6createEP6Script+0x28>)
  2fb082:	22fe      	movs	r2, #254
  2fb084:	447b      	add	r3, pc
  2fb086:	1c05      	adds	r5, r0, #0
  2fb088:	1859      	adds	r1, r3, r1
  2fb08a:	0092      	lsls	r2, r2, #2
  2fb08c:	2018      	movs	r0, #24
  2fb08e:	2301      	movs	r3, #1
  2fb090:	f786 fa46 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb094:	1c29      	adds	r1, r5, #0
  2fb096:	1c04      	adds	r4, r0, #0
  2fb098:	f7ed fc22 	bl	2e88e0 <_ZN14ScriptCommands18ActorStopForObjectC1EP6Script>
  2fb09c:	1c20      	adds	r0, r4, #0
  2fb09e:	bd70      	pop	{r4, r5, r6, pc}
  2fb0a0:	00378b00 	.word	0x00378b00
  2fb0a4:	fff48c28 	.word	0xfff48c28
