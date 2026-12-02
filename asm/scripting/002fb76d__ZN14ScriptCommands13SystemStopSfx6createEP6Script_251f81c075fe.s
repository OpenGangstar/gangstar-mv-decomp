/* _ZN14ScriptCommands13SystemStopSfx6createEP6Script
 * ScriptCommands::SystemStopSfx::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70469
 * Address: 0x002fb76d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70469
 * Status: analysis listing
 */

002fb76c <_ZN14ScriptCommands13SystemStopSfx6createEP6Script>:
  2fb76c:	b570      	push	{r4, r5, r6, lr}
  2fb76e:	4b08      	ldr	r3, [pc, #32]	(2fb790 <_ZN14ScriptCommands13SystemStopSfx6createEP6Script+0x24>)
  2fb770:	4908      	ldr	r1, [pc, #32]	(2fb794 <_ZN14ScriptCommands13SystemStopSfx6createEP6Script+0x28>)
  2fb772:	1c05      	adds	r5, r0, #0
  2fb774:	447b      	add	r3, pc
  2fb776:	1859      	adds	r1, r3, r1
  2fb778:	4a07      	ldr	r2, [pc, #28]	(2fb798 <_ZN14ScriptCommands13SystemStopSfx6createEP6Script+0x2c>)
  2fb77a:	2014      	movs	r0, #20
  2fb77c:	2301      	movs	r3, #1
  2fb77e:	f785 fecf 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb782:	1c29      	adds	r1, r5, #0
  2fb784:	1c04      	adds	r4, r0, #0
  2fb786:	f7ef fb1b 	bl	2eadc0 <_ZN14ScriptCommands13SystemStopSfxC1EP6Script>
  2fb78a:	1c20      	adds	r0, r4, #0
  2fb78c:	bd70      	pop	{r4, r5, r6, pc}
  2fb78e:	46c0      	nop			(mov r8, r8)
  2fb790:	00378410 	.word	0x00378410
  2fb794:	fff48c28 	.word	0xfff48c28
  2fb798:	0000138a 	.word	0x0000138a
