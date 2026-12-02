/* _ZN14ScriptCommands16ActorMeleeAttack6createEP6Script
 * ScriptCommands::ActorMeleeAttack::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51490
 * Address: 0x002fab99  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51490
 * Status: analysis listing
 */

002fab98 <_ZN14ScriptCommands16ActorMeleeAttack6createEP6Script>:
  2fab98:	b570      	push	{r4, r5, r6, lr}
  2fab9a:	4b08      	ldr	r3, [pc, #32]	(2fabbc <_ZN14ScriptCommands16ActorMeleeAttack6createEP6Script+0x24>)
  2fab9c:	4908      	ldr	r1, [pc, #32]	(2fabc0 <_ZN14ScriptCommands16ActorMeleeAttack6createEP6Script+0x28>)
  2fab9e:	1c05      	adds	r5, r0, #0
  2faba0:	447b      	add	r3, pc
  2faba2:	1859      	adds	r1, r3, r1
  2faba4:	4a07      	ldr	r2, [pc, #28]	(2fabc4 <_ZN14ScriptCommands16ActorMeleeAttack6createEP6Script+0x2c>)
  2faba6:	2018      	movs	r0, #24
  2faba8:	2301      	movs	r3, #1
  2fabaa:	f786 fcb9 	bl	281520 <_Z11CustomAllocjPKcii>
  2fabae:	1c29      	adds	r1, r5, #0
  2fabb0:	1c04      	adds	r4, r0, #0
  2fabb2:	f7ee fa8b 	bl	2e90cc <_ZN14ScriptCommands16ActorMeleeAttackC1EP6Script>
  2fabb6:	1c20      	adds	r0, r4, #0
  2fabb8:	bd70      	pop	{r4, r5, r6, pc}
  2fabba:	46c0      	nop			(mov r8, r8)
  2fabbc:	00378fe4 	.word	0x00378fe4
  2fabc0:	fff48c28 	.word	0xfff48c28
  2fabc4:	000006f2 	.word	0x000006f2
