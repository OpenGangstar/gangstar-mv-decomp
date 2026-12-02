/* _ZN14ScriptCommands25ActorSteerTowardDeepWater6createEP6Script
 * ScriptCommands::ActorSteerTowardDeepWater::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69711
 * Address: 0x002fb15d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69711
 * Status: analysis listing
 */

002fb15c <_ZN14ScriptCommands25ActorSteerTowardDeepWater6createEP6Script>:
  2fb15c:	b570      	push	{r4, r5, r6, lr}
  2fb15e:	4b08      	ldr	r3, [pc, #32]	(2fb180 <_ZN14ScriptCommands25ActorSteerTowardDeepWater6createEP6Script+0x24>)
  2fb160:	4908      	ldr	r1, [pc, #32]	(2fb184 <_ZN14ScriptCommands25ActorSteerTowardDeepWater6createEP6Script+0x28>)
  2fb162:	1c05      	adds	r5, r0, #0
  2fb164:	447b      	add	r3, pc
  2fb166:	1859      	adds	r1, r3, r1
  2fb168:	4a07      	ldr	r2, [pc, #28]	(2fb188 <_ZN14ScriptCommands25ActorSteerTowardDeepWater6createEP6Script+0x2c>)
  2fb16a:	2018      	movs	r0, #24
  2fb16c:	2301      	movs	r3, #1
  2fb16e:	f786 f9d7 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb172:	1c29      	adds	r1, r5, #0
  2fb174:	1c04      	adds	r4, r0, #0
  2fb176:	f7ed faff 	bl	2e8778 <_ZN14ScriptCommands25ActorSteerTowardDeepWaterC1EP6Script>
  2fb17a:	1c20      	adds	r0, r4, #0
  2fb17c:	bd70      	pop	{r4, r5, r6, pc}
  2fb17e:	46c0      	nop			(mov r8, r8)
  2fb180:	00378a20 	.word	0x00378a20
  2fb184:	fff48c28 	.word	0xfff48c28
  2fb188:	0000039f 	.word	0x0000039f
