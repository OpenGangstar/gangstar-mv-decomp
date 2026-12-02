/* _ZN14ScriptCommands14ActorMeleeKick6createEP6Script
 * ScriptCommands::ActorMeleeKick::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57865
 * Address: 0x002fabf9  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57865
 * Status: analysis listing
 */

002fabf8 <_ZN14ScriptCommands14ActorMeleeKick6createEP6Script>:
  2fabf8:	b570      	push	{r4, r5, r6, lr}
  2fabfa:	4b08      	ldr	r3, [pc, #32]	(2fac1c <_ZN14ScriptCommands14ActorMeleeKick6createEP6Script+0x24>)
  2fabfc:	4908      	ldr	r1, [pc, #32]	(2fac20 <_ZN14ScriptCommands14ActorMeleeKick6createEP6Script+0x28>)
  2fabfe:	1c05      	adds	r5, r0, #0
  2fac00:	447b      	add	r3, pc
  2fac02:	1859      	adds	r1, r3, r1
  2fac04:	4a07      	ldr	r2, [pc, #28]	(2fac24 <_ZN14ScriptCommands14ActorMeleeKick6createEP6Script+0x2c>)
  2fac06:	2018      	movs	r0, #24
  2fac08:	2301      	movs	r3, #1
  2fac0a:	f786 fc89 	bl	281520 <_Z11CustomAllocjPKcii>
  2fac0e:	1c29      	adds	r1, r5, #0
  2fac10:	1c04      	adds	r4, r0, #0
  2fac12:	f7ee fa13 	bl	2e903c <_ZN14ScriptCommands14ActorMeleeKickC1EP6Script>
  2fac16:	1c20      	adds	r0, r4, #0
  2fac18:	bd70      	pop	{r4, r5, r6, pc}
  2fac1a:	46c0      	nop			(mov r8, r8)
  2fac1c:	00378f84 	.word	0x00378f84
  2fac20:	fff48c28 	.word	0xfff48c28
  2fac24:	000006d4 	.word	0x000006d4
