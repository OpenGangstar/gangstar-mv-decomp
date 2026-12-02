/* _ZN14ScriptCommands14StoryWaitPhoto6createEP6Script
 * ScriptCommands::StoryWaitPhoto::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59398
 * Address: 0x002fb85d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59398
 * Status: analysis listing
 */

002fb85c <_ZN14ScriptCommands14StoryWaitPhoto6createEP6Script>:
  2fb85c:	b570      	push	{r4, r5, r6, lr}
  2fb85e:	4b08      	ldr	r3, [pc, #32]	(2fb880 <_ZN14ScriptCommands14StoryWaitPhoto6createEP6Script+0x24>)
  2fb860:	4908      	ldr	r1, [pc, #32]	(2fb884 <_ZN14ScriptCommands14StoryWaitPhoto6createEP6Script+0x28>)
  2fb862:	1c05      	adds	r5, r0, #0
  2fb864:	447b      	add	r3, pc
  2fb866:	1859      	adds	r1, r3, r1
  2fb868:	4a07      	ldr	r2, [pc, #28]	(2fb888 <_ZN14ScriptCommands14StoryWaitPhoto6createEP6Script+0x2c>)
  2fb86a:	2024      	movs	r0, #36
  2fb86c:	2301      	movs	r3, #1
  2fb86e:	f785 fe57 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb872:	1c29      	adds	r1, r5, #0
  2fb874:	1c04      	adds	r4, r0, #0
  2fb876:	f7ef f9eb 	bl	2eac50 <_ZN14ScriptCommands14StoryWaitPhotoC1EP6Script>
  2fb87a:	1c20      	adds	r0, r4, #0
  2fb87c:	bd70      	pop	{r4, r5, r6, pc}
  2fb87e:	46c0      	nop			(mov r8, r8)
  2fb880:	00378320 	.word	0x00378320
  2fb884:	fff48c28 	.word	0xfff48c28
  2fb888:	000012ad 	.word	0x000012ad
