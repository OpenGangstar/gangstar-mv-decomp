/* _ZN14ScriptCommands14ActorSpyTarget5setupEv
 * ScriptCommands::ActorSpyTarget::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48827
 * Address: 0x002fa89d  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48827
 * Status: analysis listing
 */

002fa89c <_ZN14ScriptCommands14ActorSpyTarget5setupEv>:
  2fa89c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fa89e:	4647      	mov	r7, r8
  2fa8a0:	b480      	push	{r7}
  2fa8a2:	1c04      	adds	r4, r0, #0
  2fa8a4:	69e1      	ldr	r1, [r4, #28]
  2fa8a6:	6840      	ldr	r0, [r0, #4]
  2fa8a8:	f7ed fae6 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2fa8ac:	1c06      	adds	r6, r0, #0
  2fa8ae:	f7d3 fa53 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fa8b2:	4d10      	ldr	r5, [pc, #64]	(2fa8f4 <_ZN14ScriptCommands14ActorSpyTarget5setupEv+0x58>)
  2fa8b4:	6840      	ldr	r0, [r0, #4]
  2fa8b6:	4910      	ldr	r1, [pc, #64]	(2fa8f8 <_ZN14ScriptCommands14ActorSpyTarget5setupEv+0x5c>)
  2fa8b8:	447d      	add	r5, pc
  2fa8ba:	4680      	mov	r8, r0
  2fa8bc:	1869      	adds	r1, r5, r1
  2fa8be:	4a0f      	ldr	r2, [pc, #60]	(2fa8fc <_ZN14ScriptCommands14ActorSpyTarget5setupEv+0x60>)
  2fa8c0:	2301      	movs	r3, #1
  2fa8c2:	201c      	movs	r0, #28
  2fa8c4:	f786 fe2c 	bl	281520 <_Z11CustomAllocjPKcii>
  2fa8c8:	1c05      	adds	r5, r0, #0
  2fa8ca:	6920      	ldr	r0, [r4, #16]
  2fa8cc:	f784 ea60 	blx	27ed90 <_stack+0x1fed90>
  2fa8d0:	1c07      	adds	r7, r0, #0
  2fa8d2:	6960      	ldr	r0, [r4, #20]
  2fa8d4:	f784 ea5c 	blx	27ed90 <_stack+0x1fed90>
  2fa8d8:	1c31      	adds	r1, r6, #0
  2fa8da:	1c03      	adds	r3, r0, #0
  2fa8dc:	1c3a      	adds	r2, r7, #0
  2fa8de:	1c28      	adds	r0, r5, #0
  2fa8e0:	f7ec f912 	bl	2e6b08 <_ZN27MissionConditionStayBetweenC1EP11LevelObjectff>
  2fa8e4:	4640      	mov	r0, r8
  2fa8e6:	1c29      	adds	r1, r5, #0
  2fa8e8:	f7ea f9e6 	bl	2e4cb8 <_ZN7Mission17registerConditionEP17IMissionCondition>
  2fa8ec:	bc04      	pop	{r2}
  2fa8ee:	4690      	mov	r8, r2
  2fa8f0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2fa8f2:	46c0      	nop			(mov r8, r8)
  2fa8f4:	003792cc 	.word	0x003792cc
  2fa8f8:	fff48c28 	.word	0xfff48c28
  2fa8fc:	00000542 	.word	0x00000542
