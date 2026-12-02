/* _ZN14ScriptCommands13SystemPlaySfx6createEP6Script
 * ScriptCommands::SystemPlaySfx::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70053
 * Address: 0x002fb79d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70053
 * Status: analysis listing
 */

002fb79c <_ZN14ScriptCommands13SystemPlaySfx6createEP6Script>:
  2fb79c:	b570      	push	{r4, r5, r6, lr}
  2fb79e:	4b08      	ldr	r3, [pc, #32]	(2fb7c0 <_ZN14ScriptCommands13SystemPlaySfx6createEP6Script+0x24>)
  2fb7a0:	4908      	ldr	r1, [pc, #32]	(2fb7c4 <_ZN14ScriptCommands13SystemPlaySfx6createEP6Script+0x28>)
  2fb7a2:	1c05      	adds	r5, r0, #0
  2fb7a4:	447b      	add	r3, pc
  2fb7a6:	1859      	adds	r1, r3, r1
  2fb7a8:	4a07      	ldr	r2, [pc, #28]	(2fb7c8 <_ZN14ScriptCommands13SystemPlaySfx6createEP6Script+0x2c>)
  2fb7aa:	2014      	movs	r0, #20
  2fb7ac:	2301      	movs	r3, #1
  2fb7ae:	f785 feb7 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb7b2:	1c29      	adds	r1, r5, #0
  2fb7b4:	1c04      	adds	r4, r0, #0
  2fb7b6:	f7ef fadf 	bl	2ead78 <_ZN14ScriptCommands13SystemPlaySfxC1EP6Script>
  2fb7ba:	1c20      	adds	r0, r4, #0
  2fb7bc:	bd70      	pop	{r4, r5, r6, pc}
  2fb7be:	46c0      	nop			(mov r8, r8)
  2fb7c0:	003783e0 	.word	0x003783e0
  2fb7c4:	fff48c28 	.word	0xfff48c28
  2fb7c8:	00001371 	.word	0x00001371
