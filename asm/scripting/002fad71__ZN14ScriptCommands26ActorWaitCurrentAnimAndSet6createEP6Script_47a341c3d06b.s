/* _ZN14ScriptCommands26ActorWaitCurrentAnimAndSet6createEP6Script
 * ScriptCommands::ActorWaitCurrentAnimAndSet::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48245
 * Address: 0x002fad71  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48245
 * Status: analysis listing
 */

002fad70 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSet6createEP6Script>:
  2fad70:	b570      	push	{r4, r5, r6, lr}
  2fad72:	4b08      	ldr	r3, [pc, #32]	(2fad94 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSet6createEP6Script+0x24>)
  2fad74:	4908      	ldr	r1, [pc, #32]	(2fad98 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSet6createEP6Script+0x28>)
  2fad76:	1c05      	adds	r5, r0, #0
  2fad78:	447b      	add	r3, pc
  2fad7a:	1859      	adds	r1, r3, r1
  2fad7c:	4a07      	ldr	r2, [pc, #28]	(2fad9c <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSet6createEP6Script+0x2c>)
  2fad7e:	2024      	movs	r0, #36
  2fad80:	2301      	movs	r3, #1
  2fad82:	f786 fbcd 	bl	281520 <_Z11CustomAllocjPKcii>
  2fad86:	1c29      	adds	r1, r5, #0
  2fad88:	1c04      	adds	r4, r0, #0
  2fad8a:	f7ee f835 	bl	2e8df8 <_ZN14ScriptCommands26ActorWaitCurrentAnimAndSetC1EP6Script>
  2fad8e:	1c20      	adds	r0, r4, #0
  2fad90:	bd70      	pop	{r4, r5, r6, pc}
  2fad92:	46c0      	nop			(mov r8, r8)
  2fad94:	00378e0c 	.word	0x00378e0c
  2fad98:	fff48c28 	.word	0xfff48c28
  2fad9c:	00000643 	.word	0x00000643
