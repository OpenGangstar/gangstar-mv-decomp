/* _ZN14ScriptCommands10CamDefault6createEP6Script
 * ScriptCommands::CamDefault::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52540
 * Address: 0x002fc385  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52540
 * Status: analysis listing
 */

002fc384 <_ZN14ScriptCommands10CamDefault6createEP6Script>:
  2fc384:	b570      	push	{r4, r5, r6, lr}
  2fc386:	4b08      	ldr	r3, [pc, #32]	(2fc3a8 <_ZN14ScriptCommands10CamDefault6createEP6Script+0x24>)
  2fc388:	4908      	ldr	r1, [pc, #32]	(2fc3ac <_ZN14ScriptCommands10CamDefault6createEP6Script+0x28>)
  2fc38a:	1c05      	adds	r5, r0, #0
  2fc38c:	447b      	add	r3, pc
  2fc38e:	1859      	adds	r1, r3, r1
  2fc390:	4a07      	ldr	r2, [pc, #28]	(2fc3b0 <_ZN14ScriptCommands10CamDefault6createEP6Script+0x2c>)
  2fc392:	2014      	movs	r0, #20
  2fc394:	2301      	movs	r3, #1
  2fc396:	f785 f8c3 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc39a:	1c29      	adds	r1, r5, #0
  2fc39c:	1c04      	adds	r4, r0, #0
  2fc39e:	f7ed fb77 	bl	2e9a90 <_ZN14ScriptCommands10CamDefaultC1EP6Script>
  2fc3a2:	1c20      	adds	r0, r4, #0
  2fc3a4:	bd70      	pop	{r4, r5, r6, pc}
  2fc3a6:	46c0      	nop			(mov r8, r8)
  2fc3a8:	003777f8 	.word	0x003777f8
  2fc3ac:	fff48c28 	.word	0xfff48c28
  2fc3b0:	000009e9 	.word	0x000009e9
