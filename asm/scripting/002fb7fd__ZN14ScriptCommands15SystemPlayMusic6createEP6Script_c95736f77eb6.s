/* _ZN14ScriptCommands15SystemPlayMusic6createEP6Script
 * ScriptCommands::SystemPlayMusic::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62247
 * Address: 0x002fb7fd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62247
 * Status: analysis listing
 */

002fb7fc <_ZN14ScriptCommands15SystemPlayMusic6createEP6Script>:
  2fb7fc:	b570      	push	{r4, r5, r6, lr}
  2fb7fe:	4b08      	ldr	r3, [pc, #32]	(2fb820 <_ZN14ScriptCommands15SystemPlayMusic6createEP6Script+0x24>)
  2fb800:	4908      	ldr	r1, [pc, #32]	(2fb824 <_ZN14ScriptCommands15SystemPlayMusic6createEP6Script+0x28>)
  2fb802:	1c05      	adds	r5, r0, #0
  2fb804:	447b      	add	r3, pc
  2fb806:	1859      	adds	r1, r3, r1
  2fb808:	4a07      	ldr	r2, [pc, #28]	(2fb828 <_ZN14ScriptCommands15SystemPlayMusic6createEP6Script+0x2c>)
  2fb80a:	2018      	movs	r0, #24
  2fb80c:	2301      	movs	r3, #1
  2fb80e:	f785 fe87 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb812:	1c29      	adds	r1, r5, #0
  2fb814:	1c04      	adds	r4, r0, #0
  2fb816:	f7ef fa65 	bl	2eace4 <_ZN14ScriptCommands15SystemPlayMusicC1EP6Script>
  2fb81a:	1c20      	adds	r0, r4, #0
  2fb81c:	bd70      	pop	{r4, r5, r6, pc}
  2fb81e:	46c0      	nop			(mov r8, r8)
  2fb820:	00378380 	.word	0x00378380
  2fb824:	fff48c28 	.word	0xfff48c28
  2fb828:	00001346 	.word	0x00001346
