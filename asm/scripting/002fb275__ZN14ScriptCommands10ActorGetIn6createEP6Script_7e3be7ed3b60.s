/* _ZN14ScriptCommands10ActorGetIn6createEP6Script
 * ScriptCommands::ActorGetIn::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54803
 * Address: 0x002fb275  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54803
 * Status: analysis listing
 */

002fb274 <_ZN14ScriptCommands10ActorGetIn6createEP6Script>:
  2fb274:	b570      	push	{r4, r5, r6, lr}
  2fb276:	4b08      	ldr	r3, [pc, #32]	(2fb298 <_ZN14ScriptCommands10ActorGetIn6createEP6Script+0x24>)
  2fb278:	4908      	ldr	r1, [pc, #32]	(2fb29c <_ZN14ScriptCommands10ActorGetIn6createEP6Script+0x28>)
  2fb27a:	1c05      	adds	r5, r0, #0
  2fb27c:	447b      	add	r3, pc
  2fb27e:	1859      	adds	r1, r3, r1
  2fb280:	4a07      	ldr	r2, [pc, #28]	(2fb2a0 <_ZN14ScriptCommands10ActorGetIn6createEP6Script+0x2c>)
  2fb282:	2024      	movs	r0, #36
  2fb284:	2301      	movs	r3, #1
  2fb286:	f786 f94b 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb28a:	1c29      	adds	r1, r5, #0
  2fb28c:	1c04      	adds	r4, r0, #0
  2fb28e:	f7ed f98b 	bl	2e85a8 <_ZN14ScriptCommands10ActorGetInC1EP6Script>
  2fb292:	1c20      	adds	r0, r4, #0
  2fb294:	bd70      	pop	{r4, r5, r6, pc}
  2fb296:	46c0      	nop			(mov r8, r8)
  2fb298:	00378908 	.word	0x00378908
  2fb29c:	fff48c28 	.word	0xfff48c28
  2fb2a0:	00000216 	.word	0x00000216
