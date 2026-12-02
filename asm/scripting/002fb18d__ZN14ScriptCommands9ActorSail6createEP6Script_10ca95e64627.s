/* _ZN14ScriptCommands9ActorSail6createEP6Script
 * ScriptCommands::ActorSail::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65031
 * Address: 0x002fb18d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65031
 * Status: analysis listing
 */

002fb18c <_ZN14ScriptCommands9ActorSail6createEP6Script>:
  2fb18c:	b570      	push	{r4, r5, r6, lr}
  2fb18e:	4b08      	ldr	r3, [pc, #32]	(2fb1b0 <_ZN14ScriptCommands9ActorSail6createEP6Script+0x24>)
  2fb190:	4908      	ldr	r1, [pc, #32]	(2fb1b4 <_ZN14ScriptCommands9ActorSail6createEP6Script+0x28>)
  2fb192:	22e2      	movs	r2, #226
  2fb194:	447b      	add	r3, pc
  2fb196:	1c05      	adds	r5, r0, #0
  2fb198:	1859      	adds	r1, r3, r1
  2fb19a:	0092      	lsls	r2, r2, #2
  2fb19c:	2018      	movs	r0, #24
  2fb19e:	2301      	movs	r3, #1
  2fb1a0:	f786 f9be 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb1a4:	1c29      	adds	r1, r5, #0
  2fb1a6:	1c04      	adds	r4, r0, #0
  2fb1a8:	f7ed fac2 	bl	2e8730 <_ZN14ScriptCommands9ActorSailC1EP6Script>
  2fb1ac:	1c20      	adds	r0, r4, #0
  2fb1ae:	bd70      	pop	{r4, r5, r6, pc}
  2fb1b0:	003789f0 	.word	0x003789f0
  2fb1b4:	fff48c28 	.word	0xfff48c28
