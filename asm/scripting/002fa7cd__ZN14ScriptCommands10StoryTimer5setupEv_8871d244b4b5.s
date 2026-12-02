/* _ZN14ScriptCommands10StoryTimer5setupEv
 * ScriptCommands::StoryTimer::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59917
 * Address: 0x002fa7cd  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59917
 * Status: analysis listing
 */

002fa7cc <_ZN14ScriptCommands10StoryTimer5setupEv>:
  2fa7cc:	b570      	push	{r4, r5, r6, lr}
  2fa7ce:	6903      	ldr	r3, [r0, #16]
  2fa7d0:	1c05      	adds	r5, r0, #0
  2fa7d2:	4c0b      	ldr	r4, [pc, #44]	(2fa800 <_ZN14ScriptCommands10StoryTimer5setupEv+0x34>)
  2fa7d4:	6143      	str	r3, [r0, #20]
  2fa7d6:	f7d3 fabf 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2fa7da:	490a      	ldr	r1, [pc, #40]	(2fa804 <_ZN14ScriptCommands10StoryTimer5setupEv+0x38>)
  2fa7dc:	447c      	add	r4, pc
  2fa7de:	6846      	ldr	r6, [r0, #4]
  2fa7e0:	4a09      	ldr	r2, [pc, #36]	(2fa808 <_ZN14ScriptCommands10StoryTimer5setupEv+0x3c>)
  2fa7e2:	2301      	movs	r3, #1
  2fa7e4:	1861      	adds	r1, r4, r1
  2fa7e6:	2008      	movs	r0, #8
  2fa7e8:	f786 fe9a 	bl	281520 <_Z11CustomAllocjPKcii>
  2fa7ec:	6969      	ldr	r1, [r5, #20]
  2fa7ee:	1c04      	adds	r4, r0, #0
  2fa7f0:	f7eb f940 	bl	2e5a74 <_ZN23MissionConditionBeQuickC1Ei>
  2fa7f4:	1c30      	adds	r0, r6, #0
  2fa7f6:	1c21      	adds	r1, r4, #0
  2fa7f8:	f7ea fa5e 	bl	2e4cb8 <_ZN7Mission17registerConditionEP17IMissionCondition>
  2fa7fc:	bd70      	pop	{r4, r5, r6, pc}
  2fa7fe:	46c0      	nop			(mov r8, r8)
  2fa800:	003793a8 	.word	0x003793a8
  2fa804:	fff48c28 	.word	0xfff48c28
  2fa808:	000010b0 	.word	0x000010b0
