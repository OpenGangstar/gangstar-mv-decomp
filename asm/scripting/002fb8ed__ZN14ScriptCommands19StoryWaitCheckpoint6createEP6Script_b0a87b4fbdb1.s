/* _ZN14ScriptCommands19StoryWaitCheckpoint6createEP6Script
 * ScriptCommands::StoryWaitCheckpoint::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50272
 * Address: 0x002fb8ed  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50272
 * Status: analysis listing
 */

002fb8ec <_ZN14ScriptCommands19StoryWaitCheckpoint6createEP6Script>:
  2fb8ec:	b570      	push	{r4, r5, r6, lr}
  2fb8ee:	4b08      	ldr	r3, [pc, #32]	(2fb910 <_ZN14ScriptCommands19StoryWaitCheckpoint6createEP6Script+0x24>)
  2fb8f0:	4908      	ldr	r1, [pc, #32]	(2fb914 <_ZN14ScriptCommands19StoryWaitCheckpoint6createEP6Script+0x28>)
  2fb8f2:	1c05      	adds	r5, r0, #0
  2fb8f4:	447b      	add	r3, pc
  2fb8f6:	1859      	adds	r1, r3, r1
  2fb8f8:	4a07      	ldr	r2, [pc, #28]	(2fb918 <_ZN14ScriptCommands19StoryWaitCheckpoint6createEP6Script+0x2c>)
  2fb8fa:	201c      	movs	r0, #28
  2fb8fc:	2301      	movs	r3, #1
  2fb8fe:	f785 fe0f 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb902:	1c29      	adds	r1, r5, #0
  2fb904:	1c04      	adds	r4, r0, #0
  2fb906:	f7ef f92d 	bl	2eab64 <_ZN14ScriptCommands19StoryWaitCheckpointC1EP6Script>
  2fb90a:	1c20      	adds	r0, r4, #0
  2fb90c:	bd70      	pop	{r4, r5, r6, pc}
  2fb90e:	46c0      	nop			(mov r8, r8)
  2fb910:	00378290 	.word	0x00378290
  2fb914:	fff48c28 	.word	0xfff48c28
  2fb918:	0000116e 	.word	0x0000116e
