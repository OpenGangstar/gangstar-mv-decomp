/* _ZN14ScriptCommands10ActorRunTo6createEP6Script
 * ScriptCommands::ActorRunTo::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63644
 * Address: 0x002faf75  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63644
 * Status: analysis listing
 */

002faf74 <_ZN14ScriptCommands10ActorRunTo6createEP6Script>:
  2faf74:	b570      	push	{r4, r5, r6, lr}
  2faf76:	4b08      	ldr	r3, [pc, #32]	(2faf98 <_ZN14ScriptCommands10ActorRunTo6createEP6Script+0x24>)
  2faf78:	4908      	ldr	r1, [pc, #32]	(2faf9c <_ZN14ScriptCommands10ActorRunTo6createEP6Script+0x28>)
  2faf7a:	228d      	movs	r2, #141
  2faf7c:	447b      	add	r3, pc
  2faf7e:	1c05      	adds	r5, r0, #0
  2faf80:	1859      	adds	r1, r3, r1
  2faf82:	00d2      	lsls	r2, r2, #3
  2faf84:	2020      	movs	r0, #32
  2faf86:	2301      	movs	r3, #1
  2faf88:	f786 faca 	bl	281520 <_Z11CustomAllocjPKcii>
  2faf8c:	1c29      	adds	r1, r5, #0
  2faf8e:	1c04      	adds	r4, r0, #0
  2faf90:	f7ed fd7e 	bl	2e8a90 <_ZN14ScriptCommands10ActorRunToC1EP6Script>
  2faf94:	1c20      	adds	r0, r4, #0
  2faf96:	bd70      	pop	{r4, r5, r6, pc}
  2faf98:	00378c08 	.word	0x00378c08
  2faf9c:	fff48c28 	.word	0xfff48c28
