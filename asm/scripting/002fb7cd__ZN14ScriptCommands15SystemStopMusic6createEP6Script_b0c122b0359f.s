/* _ZN14ScriptCommands15SystemStopMusic6createEP6Script
 * ScriptCommands::SystemStopMusic::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67455
 * Address: 0x002fb7cd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67455
 * Status: analysis listing
 */

002fb7cc <_ZN14ScriptCommands15SystemStopMusic6createEP6Script>:
  2fb7cc:	b570      	push	{r4, r5, r6, lr}
  2fb7ce:	4b08      	ldr	r3, [pc, #32]	(2fb7f0 <_ZN14ScriptCommands15SystemStopMusic6createEP6Script+0x24>)
  2fb7d0:	4908      	ldr	r1, [pc, #32]	(2fb7f4 <_ZN14ScriptCommands15SystemStopMusic6createEP6Script+0x28>)
  2fb7d2:	1c05      	adds	r5, r0, #0
  2fb7d4:	447b      	add	r3, pc
  2fb7d6:	1859      	adds	r1, r3, r1
  2fb7d8:	4a07      	ldr	r2, [pc, #28]	(2fb7f8 <_ZN14ScriptCommands15SystemStopMusic6createEP6Script+0x2c>)
  2fb7da:	2014      	movs	r0, #20
  2fb7dc:	2301      	movs	r3, #1
  2fb7de:	f785 fe9f 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb7e2:	1c29      	adds	r1, r5, #0
  2fb7e4:	1c04      	adds	r4, r0, #0
  2fb7e6:	f7ef faa3 	bl	2ead30 <_ZN14ScriptCommands15SystemStopMusicC1EP6Script>
  2fb7ea:	1c20      	adds	r0, r4, #0
  2fb7ec:	bd70      	pop	{r4, r5, r6, pc}
  2fb7ee:	46c0      	nop			(mov r8, r8)
  2fb7f0:	003783b0 	.word	0x003783b0
  2fb7f4:	fff48c28 	.word	0xfff48c28
  2fb7f8:	0000135e 	.word	0x0000135e
