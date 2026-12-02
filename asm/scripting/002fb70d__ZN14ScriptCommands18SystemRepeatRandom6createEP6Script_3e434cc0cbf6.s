/* _ZN14ScriptCommands18SystemRepeatRandom6createEP6Script
 * ScriptCommands::SystemRepeatRandom::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68522
 * Address: 0x002fb70d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68522
 * Status: analysis listing
 */

002fb70c <_ZN14ScriptCommands18SystemRepeatRandom6createEP6Script>:
  2fb70c:	b570      	push	{r4, r5, r6, lr}
  2fb70e:	4b08      	ldr	r3, [pc, #32]	(2fb730 <_ZN14ScriptCommands18SystemRepeatRandom6createEP6Script+0x24>)
  2fb710:	4908      	ldr	r1, [pc, #32]	(2fb734 <_ZN14ScriptCommands18SystemRepeatRandom6createEP6Script+0x28>)
  2fb712:	1c05      	adds	r5, r0, #0
  2fb714:	447b      	add	r3, pc
  2fb716:	1859      	adds	r1, r3, r1
  2fb718:	4a07      	ldr	r2, [pc, #28]	(2fb738 <_ZN14ScriptCommands18SystemRepeatRandom6createEP6Script+0x2c>)
  2fb71a:	2020      	movs	r0, #32
  2fb71c:	2301      	movs	r3, #1
  2fb71e:	f785 feff 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb722:	1c29      	adds	r1, r5, #0
  2fb724:	1c04      	adds	r4, r0, #0
  2fb726:	f7ef fb99 	bl	2eae5c <_ZN14ScriptCommands18SystemRepeatRandomC1EP6Script>
  2fb72a:	1c20      	adds	r0, r4, #0
  2fb72c:	bd70      	pop	{r4, r5, r6, pc}
  2fb72e:	46c0      	nop			(mov r8, r8)
  2fb730:	00378470 	.word	0x00378470
  2fb734:	fff48c28 	.word	0xfff48c28
  2fb738:	000013aa 	.word	0x000013aa
