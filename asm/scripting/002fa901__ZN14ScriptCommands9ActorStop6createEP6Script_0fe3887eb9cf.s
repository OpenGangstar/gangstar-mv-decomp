/* _ZN14ScriptCommands9ActorStop6createEP6Script
 * ScriptCommands::ActorStop::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55891
 * Address: 0x002fa901  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55891
 * Status: analysis listing
 */

002fa900 <_ZN14ScriptCommands9ActorStop6createEP6Script>:
  2fa900:	b570      	push	{r4, r5, r6, lr}
  2fa902:	4b08      	ldr	r3, [pc, #32]	(2fa924 <_ZN14ScriptCommands9ActorStop6createEP6Script+0x24>)
  2fa904:	4908      	ldr	r1, [pc, #32]	(2fa928 <_ZN14ScriptCommands9ActorStop6createEP6Script+0x28>)
  2fa906:	1c05      	adds	r5, r0, #0
  2fa908:	447b      	add	r3, pc
  2fa90a:	1859      	adds	r1, r3, r1
  2fa90c:	4a07      	ldr	r2, [pc, #28]	(2fa92c <_ZN14ScriptCommands9ActorStop6createEP6Script+0x2c>)
  2fa90e:	2018      	movs	r0, #24
  2fa910:	2301      	movs	r3, #1
  2fa912:	f786 fe05 	bl	281520 <_Z11CustomAllocjPKcii>
  2fa916:	1c29      	adds	r1, r5, #0
  2fa918:	1c04      	adds	r4, r0, #0
  2fa91a:	f7ee fdcf 	bl	2e94bc <_ZN14ScriptCommands9ActorStopC1EP6Script>
  2fa91e:	1c20      	adds	r0, r4, #0
  2fa920:	bd70      	pop	{r4, r5, r6, pc}
  2fa922:	46c0      	nop			(mov r8, r8)
  2fa924:	0037927c 	.word	0x0037927c
  2fa928:	fff48c28 	.word	0xfff48c28
  2fa92c:	00000811 	.word	0x00000811
