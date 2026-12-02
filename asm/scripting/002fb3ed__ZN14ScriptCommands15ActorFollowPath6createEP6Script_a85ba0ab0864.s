/* _ZN14ScriptCommands15ActorFollowPath6createEP6Script
 * ScriptCommands::ActorFollowPath::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63418
 * Address: 0x002fb3ed  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63418
 * Status: analysis listing
 */

002fb3ec <_ZN14ScriptCommands15ActorFollowPath6createEP6Script>:
  2fb3ec:	b570      	push	{r4, r5, r6, lr}
  2fb3ee:	4b08      	ldr	r3, [pc, #32]	(2fb410 <_ZN14ScriptCommands15ActorFollowPath6createEP6Script+0x24>)
  2fb3f0:	4908      	ldr	r1, [pc, #32]	(2fb414 <_ZN14ScriptCommands15ActorFollowPath6createEP6Script+0x28>)
  2fb3f2:	2281      	movs	r2, #129
  2fb3f4:	447b      	add	r3, pc
  2fb3f6:	1c05      	adds	r5, r0, #0
  2fb3f8:	1859      	adds	r1, r3, r1
  2fb3fa:	0052      	lsls	r2, r2, #1
  2fb3fc:	2018      	movs	r0, #24
  2fb3fe:	2301      	movs	r3, #1
  2fb400:	f786 f88e 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb404:	1c29      	adds	r1, r5, #0
  2fb406:	1c04      	adds	r4, r0, #0
  2fb408:	f7ec ffae 	bl	2e8368 <_ZN14ScriptCommands15ActorFollowPathC1EP6Script>
  2fb40c:	1c20      	adds	r0, r4, #0
  2fb40e:	bd70      	pop	{r4, r5, r6, pc}
  2fb410:	00378790 	.word	0x00378790
  2fb414:	fff48c28 	.word	0xfff48c28
