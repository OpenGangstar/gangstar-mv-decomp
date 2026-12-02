/* _ZN14ScriptCommands9ActorGoTo6createEP6Script
 * ScriptCommands::ActorGoTo::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66791
 * Address: 0x002fb391  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66791
 * Status: analysis listing
 */

002fb390 <_ZN14ScriptCommands9ActorGoTo6createEP6Script>:
  2fb390:	b570      	push	{r4, r5, r6, lr}
  2fb392:	4b08      	ldr	r3, [pc, #32]	(2fb3b4 <_ZN14ScriptCommands9ActorGoTo6createEP6Script+0x24>)
  2fb394:	4908      	ldr	r1, [pc, #32]	(2fb3b8 <_ZN14ScriptCommands9ActorGoTo6createEP6Script+0x28>)
  2fb396:	22c2      	movs	r2, #194
  2fb398:	447b      	add	r3, pc
  2fb39a:	1c05      	adds	r5, r0, #0
  2fb39c:	1859      	adds	r1, r3, r1
  2fb39e:	0052      	lsls	r2, r2, #1
  2fb3a0:	2018      	movs	r0, #24
  2fb3a2:	2301      	movs	r3, #1
  2fb3a4:	f786 f8bc 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb3a8:	1c29      	adds	r1, r5, #0
  2fb3aa:	1c04      	adds	r4, r0, #0
  2fb3ac:	f7ed f824 	bl	2e83f8 <_ZN14ScriptCommands9ActorGoToC1EP6Script>
  2fb3b0:	1c20      	adds	r0, r4, #0
  2fb3b2:	bd70      	pop	{r4, r5, r6, pc}
  2fb3b4:	003787ec 	.word	0x003787ec
  2fb3b8:	fff48c28 	.word	0xfff48c28
