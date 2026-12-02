/* _ZN14ScriptCommands15ActorReposition6createEP6Script
 * ScriptCommands::ActorReposition::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56446
 * Address: 0x002fa9c1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56446
 * Status: analysis listing
 */

002fa9c0 <_ZN14ScriptCommands15ActorReposition6createEP6Script>:
  2fa9c0:	b570      	push	{r4, r5, r6, lr}
  2fa9c2:	4b08      	ldr	r3, [pc, #32]	(2fa9e4 <_ZN14ScriptCommands15ActorReposition6createEP6Script+0x24>)
  2fa9c4:	4908      	ldr	r1, [pc, #32]	(2fa9e8 <_ZN14ScriptCommands15ActorReposition6createEP6Script+0x28>)
  2fa9c6:	1c05      	adds	r5, r0, #0
  2fa9c8:	447b      	add	r3, pc
  2fa9ca:	1859      	adds	r1, r3, r1
  2fa9cc:	4a07      	ldr	r2, [pc, #28]	(2fa9ec <_ZN14ScriptCommands15ActorReposition6createEP6Script+0x2c>)
  2fa9ce:	2018      	movs	r0, #24
  2fa9d0:	2301      	movs	r3, #1
  2fa9d2:	f786 fda5 	bl	281520 <_Z11CustomAllocjPKcii>
  2fa9d6:	1c29      	adds	r1, r5, #0
  2fa9d8:	1c04      	adds	r4, r0, #0
  2fa9da:	f7ee fcdf 	bl	2e939c <_ZN14ScriptCommands15ActorRepositionC1EP6Script>
  2fa9de:	1c20      	adds	r0, r4, #0
  2fa9e0:	bd70      	pop	{r4, r5, r6, pc}
  2fa9e2:	46c0      	nop			(mov r8, r8)
  2fa9e4:	003791bc 	.word	0x003791bc
  2fa9e8:	fff48c28 	.word	0xfff48c28
  2fa9ec:	000007be 	.word	0x000007be
