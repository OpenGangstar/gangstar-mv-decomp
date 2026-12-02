/* _ZN14ScriptCommands12SystemRandom6createEP6Script
 * ScriptCommands::SystemRandom::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71651
 * Address: 0x002fb73d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71651
 * Status: analysis listing
 */

002fb73c <_ZN14ScriptCommands12SystemRandom6createEP6Script>:
  2fb73c:	b570      	push	{r4, r5, r6, lr}
  2fb73e:	4b08      	ldr	r3, [pc, #32]	(2fb760 <_ZN14ScriptCommands12SystemRandom6createEP6Script+0x24>)
  2fb740:	4908      	ldr	r1, [pc, #32]	(2fb764 <_ZN14ScriptCommands12SystemRandom6createEP6Script+0x28>)
  2fb742:	1c05      	adds	r5, r0, #0
  2fb744:	447b      	add	r3, pc
  2fb746:	1859      	adds	r1, r3, r1
  2fb748:	4a07      	ldr	r2, [pc, #28]	(2fb768 <_ZN14ScriptCommands12SystemRandom6createEP6Script+0x2c>)
  2fb74a:	201c      	movs	r0, #28
  2fb74c:	2301      	movs	r3, #1
  2fb74e:	f785 fee7 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb752:	1c29      	adds	r1, r5, #0
  2fb754:	1c04      	adds	r4, r0, #0
  2fb756:	f7ef fb59 	bl	2eae0c <_ZN14ScriptCommands12SystemRandomC1EP6Script>
  2fb75a:	1c20      	adds	r0, r4, #0
  2fb75c:	bd70      	pop	{r4, r5, r6, pc}
  2fb75e:	46c0      	nop			(mov r8, r8)
  2fb760:	00378440 	.word	0x00378440
  2fb764:	fff48c28 	.word	0xfff48c28
  2fb768:	0000139d 	.word	0x0000139d
