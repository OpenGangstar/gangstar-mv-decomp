/* _ZN14ScriptCommands12RaceAddRival6createEP6Script
 * ScriptCommands::RaceAddRival::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49224
 * Address: 0x002fb5ed  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49224
 * Status: analysis listing
 */

002fb5ec <_ZN14ScriptCommands12RaceAddRival6createEP6Script>:
  2fb5ec:	b570      	push	{r4, r5, r6, lr}
  2fb5ee:	4b08      	ldr	r3, [pc, #32]	(2fb610 <_ZN14ScriptCommands12RaceAddRival6createEP6Script+0x24>)
  2fb5f0:	4908      	ldr	r1, [pc, #32]	(2fb614 <_ZN14ScriptCommands12RaceAddRival6createEP6Script+0x28>)
  2fb5f2:	1c05      	adds	r5, r0, #0
  2fb5f4:	447b      	add	r3, pc
  2fb5f6:	1859      	adds	r1, r3, r1
  2fb5f8:	4a07      	ldr	r2, [pc, #28]	(2fb618 <_ZN14ScriptCommands12RaceAddRival6createEP6Script+0x2c>)
  2fb5fa:	2024      	movs	r0, #36
  2fb5fc:	2301      	movs	r3, #1
  2fb5fe:	f785 ff8f 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb602:	1c29      	adds	r1, r5, #0
  2fb604:	1c04      	adds	r4, r0, #0
  2fb606:	f7ef fd1b 	bl	2eb040 <_ZN14ScriptCommands12RaceAddRivalC1EP6Script>
  2fb60a:	1c20      	adds	r0, r4, #0
  2fb60c:	bd70      	pop	{r4, r5, r6, pc}
  2fb60e:	46c0      	nop			(mov r8, r8)
  2fb610:	00378590 	.word	0x00378590
  2fb614:	fff48c28 	.word	0xfff48c28
  2fb618:	0000148f 	.word	0x0000148f
