/* _ZN14ScriptCommands11ActorReload6createEP6Script
 * ScriptCommands::ActorReload::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62733
 * Address: 0x002faadd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62733
 * Status: analysis listing
 */

002faadc <_ZN14ScriptCommands11ActorReload6createEP6Script>:
  2faadc:	b570      	push	{r4, r5, r6, lr}
  2faade:	4b08      	ldr	r3, [pc, #32]	(2fab00 <_ZN14ScriptCommands11ActorReload6createEP6Script+0x24>)
  2faae0:	4908      	ldr	r1, [pc, #32]	(2fab04 <_ZN14ScriptCommands11ActorReload6createEP6Script+0x28>)
  2faae2:	1c05      	adds	r5, r0, #0
  2faae4:	447b      	add	r3, pc
  2faae6:	1859      	adds	r1, r3, r1
  2faae8:	4a07      	ldr	r2, [pc, #28]	(2fab08 <_ZN14ScriptCommands11ActorReload6createEP6Script+0x2c>)
  2faaea:	2018      	movs	r0, #24
  2faaec:	2301      	movs	r3, #1
  2faaee:	f786 fd17 	bl	281520 <_Z11CustomAllocjPKcii>
  2faaf2:	1c29      	adds	r1, r5, #0
  2faaf4:	1c04      	adds	r4, r0, #0
  2faaf6:	f7ee fb79 	bl	2e91ec <_ZN14ScriptCommands11ActorReloadC1EP6Script>
  2faafa:	1c20      	adds	r0, r4, #0
  2faafc:	bd70      	pop	{r4, r5, r6, pc}
  2faafe:	46c0      	nop			(mov r8, r8)
  2fab00:	003790a0 	.word	0x003790a0
  2fab04:	fff48c28 	.word	0xfff48c28
  2fab08:	0000072e 	.word	0x0000072e
