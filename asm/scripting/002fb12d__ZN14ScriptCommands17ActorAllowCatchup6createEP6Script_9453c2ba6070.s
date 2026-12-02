/* _ZN14ScriptCommands17ActorAllowCatchup6createEP6Script
 * ScriptCommands::ActorAllowCatchup::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59907
 * Address: 0x002fb12d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59907
 * Status: analysis listing
 */

002fb12c <_ZN14ScriptCommands17ActorAllowCatchup6createEP6Script>:
  2fb12c:	b570      	push	{r4, r5, r6, lr}
  2fb12e:	4b08      	ldr	r3, [pc, #32]	(2fb150 <_ZN14ScriptCommands17ActorAllowCatchup6createEP6Script+0x24>)
  2fb130:	4908      	ldr	r1, [pc, #32]	(2fb154 <_ZN14ScriptCommands17ActorAllowCatchup6createEP6Script+0x28>)
  2fb132:	1c05      	adds	r5, r0, #0
  2fb134:	447b      	add	r3, pc
  2fb136:	1859      	adds	r1, r3, r1
  2fb138:	4a07      	ldr	r2, [pc, #28]	(2fb158 <_ZN14ScriptCommands17ActorAllowCatchup6createEP6Script+0x2c>)
  2fb13a:	2018      	movs	r0, #24
  2fb13c:	2301      	movs	r3, #1
  2fb13e:	f786 f9ef 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb142:	1c29      	adds	r1, r5, #0
  2fb144:	1c04      	adds	r4, r0, #0
  2fb146:	f7ed fb3b 	bl	2e87c0 <_ZN14ScriptCommands17ActorAllowCatchupC1EP6Script>
  2fb14a:	1c20      	adds	r0, r4, #0
  2fb14c:	bd70      	pop	{r4, r5, r6, pc}
  2fb14e:	46c0      	nop			(mov r8, r8)
  2fb150:	00378a50 	.word	0x00378a50
  2fb154:	fff48c28 	.word	0xfff48c28
  2fb158:	000003af 	.word	0x000003af
