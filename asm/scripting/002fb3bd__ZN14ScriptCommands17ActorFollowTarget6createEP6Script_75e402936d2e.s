/* _ZN14ScriptCommands17ActorFollowTarget6createEP6Script
 * ScriptCommands::ActorFollowTarget::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64515
 * Address: 0x002fb3bd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64515
 * Status: analysis listing
 */

002fb3bc <_ZN14ScriptCommands17ActorFollowTarget6createEP6Script>:
  2fb3bc:	b570      	push	{r4, r5, r6, lr}
  2fb3be:	4b08      	ldr	r3, [pc, #32]	(2fb3e0 <_ZN14ScriptCommands17ActorFollowTarget6createEP6Script+0x24>)
  2fb3c0:	4908      	ldr	r1, [pc, #32]	(2fb3e4 <_ZN14ScriptCommands17ActorFollowTarget6createEP6Script+0x28>)
  2fb3c2:	1c05      	adds	r5, r0, #0
  2fb3c4:	447b      	add	r3, pc
  2fb3c6:	1859      	adds	r1, r3, r1
  2fb3c8:	4a07      	ldr	r2, [pc, #28]	(2fb3e8 <_ZN14ScriptCommands17ActorFollowTarget6createEP6Script+0x2c>)
  2fb3ca:	2018      	movs	r0, #24
  2fb3cc:	2301      	movs	r3, #1
  2fb3ce:	f786 f8a7 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb3d2:	1c29      	adds	r1, r5, #0
  2fb3d4:	1c04      	adds	r4, r0, #0
  2fb3d6:	f7ec ffeb 	bl	2e83b0 <_ZN14ScriptCommands17ActorFollowTargetC1EP6Script>
  2fb3da:	1c20      	adds	r0, r4, #0
  2fb3dc:	bd70      	pop	{r4, r5, r6, pc}
  2fb3de:	46c0      	nop			(mov r8, r8)
  2fb3e0:	003787c0 	.word	0x003787c0
  2fb3e4:	fff48c28 	.word	0xfff48c28
  2fb3e8:	00000153 	.word	0x00000153
