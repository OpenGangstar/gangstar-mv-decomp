/* _ZN14ScriptCommands6CamSet6createEP6Script
 * ScriptCommands::CamSet::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55484
 * Address: 0x002fc355  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55484
 * Status: analysis listing
 */

002fc354 <_ZN14ScriptCommands6CamSet6createEP6Script>:
  2fc354:	b570      	push	{r4, r5, r6, lr}
  2fc356:	4b08      	ldr	r3, [pc, #32]	(2fc378 <_ZN14ScriptCommands6CamSet6createEP6Script+0x24>)
  2fc358:	4908      	ldr	r1, [pc, #32]	(2fc37c <_ZN14ScriptCommands6CamSet6createEP6Script+0x28>)
  2fc35a:	1c05      	adds	r5, r0, #0
  2fc35c:	447b      	add	r3, pc
  2fc35e:	1859      	adds	r1, r3, r1
  2fc360:	4a07      	ldr	r2, [pc, #28]	(2fc380 <_ZN14ScriptCommands6CamSet6createEP6Script+0x2c>)
  2fc362:	2024      	movs	r0, #36
  2fc364:	2301      	movs	r3, #1
  2fc366:	f785 f8db 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc36a:	1c29      	adds	r1, r5, #0
  2fc36c:	1c04      	adds	r4, r0, #0
  2fc36e:	f7ed fbb3 	bl	2e9ad8 <_ZN14ScriptCommands6CamSetC1EP6Script>
  2fc372:	1c20      	adds	r0, r4, #0
  2fc374:	bd70      	pop	{r4, r5, r6, pc}
  2fc376:	46c0      	nop			(mov r8, r8)
  2fc378:	00377828 	.word	0x00377828
  2fc37c:	fff48c28 	.word	0xfff48c28
  2fc380:	00000a1b 	.word	0x00000a1b
