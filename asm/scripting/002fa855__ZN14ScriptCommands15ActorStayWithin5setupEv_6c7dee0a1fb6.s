/* _ZN14ScriptCommands15ActorStayWithin5setupEv
 * ScriptCommands::ActorStayWithin::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70231
 * Address: 0x002fa855  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70231
 * Status: analysis listing
 */

002fa854 <_ZN14ScriptCommands15ActorStayWithin5setupEv>:
  2fa854:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2fa856:	1c04      	adds	r4, r0, #0
  2fa858:	69e1      	ldr	r1, [r4, #28]
  2fa85a:	6840      	ldr	r0, [r0, #4]
  2fa85c:	f7ed fb0c 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2fa860:	1c06      	adds	r6, r0, #0
  2fa862:	f7d3 fa79 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fa866:	4d0a      	ldr	r5, [pc, #40]	(2fa890 <_ZN14ScriptCommands15ActorStayWithin5setupEv+0x3c>)
  2fa868:	490a      	ldr	r1, [pc, #40]	(2fa894 <_ZN14ScriptCommands15ActorStayWithin5setupEv+0x40>)
  2fa86a:	6847      	ldr	r7, [r0, #4]
  2fa86c:	447d      	add	r5, pc
  2fa86e:	1869      	adds	r1, r5, r1
  2fa870:	4a09      	ldr	r2, [pc, #36]	(2fa898 <_ZN14ScriptCommands15ActorStayWithin5setupEv+0x44>)
  2fa872:	2301      	movs	r3, #1
  2fa874:	2018      	movs	r0, #24
  2fa876:	f786 fe53 	bl	281520 <_Z11CustomAllocjPKcii>
  2fa87a:	1c31      	adds	r1, r6, #0
  2fa87c:	1c05      	adds	r5, r0, #0
  2fa87e:	6922      	ldr	r2, [r4, #16]
  2fa880:	6963      	ldr	r3, [r4, #20]
  2fa882:	f7ec fbb5 	bl	2e6ff0 <_ZN26MissionConditionStayWithinC1EP11LevelObjectii>
  2fa886:	1c38      	adds	r0, r7, #0
  2fa888:	1c29      	adds	r1, r5, #0
  2fa88a:	f7ea fa15 	bl	2e4cb8 <_ZN7Mission17registerConditionEP17IMissionCondition>
  2fa88e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2fa890:	00379318 	.word	0x00379318
  2fa894:	fff48c28 	.word	0xfff48c28
  2fa898:	0000054f 	.word	0x0000054f
