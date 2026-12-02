/* _ZN14ScriptCommands11ActorCombat6createEP6Script
 * ScriptCommands::ActorCombat::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62631
 * Address: 0x002fa991  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62631
 * Status: analysis listing
 */

002fa990 <_ZN14ScriptCommands11ActorCombat6createEP6Script>:
  2fa990:	b570      	push	{r4, r5, r6, lr}
  2fa992:	4b08      	ldr	r3, [pc, #32]	(2fa9b4 <_ZN14ScriptCommands11ActorCombat6createEP6Script+0x24>)
  2fa994:	4908      	ldr	r1, [pc, #32]	(2fa9b8 <_ZN14ScriptCommands11ActorCombat6createEP6Script+0x28>)
  2fa996:	1c05      	adds	r5, r0, #0
  2fa998:	447b      	add	r3, pc
  2fa99a:	1859      	adds	r1, r3, r1
  2fa99c:	4a07      	ldr	r2, [pc, #28]	(2fa9bc <_ZN14ScriptCommands11ActorCombat6createEP6Script+0x2c>)
  2fa99e:	2018      	movs	r0, #24
  2fa9a0:	2301      	movs	r3, #1
  2fa9a2:	f786 fdbd 	bl	281520 <_Z11CustomAllocjPKcii>
  2fa9a6:	1c29      	adds	r1, r5, #0
  2fa9a8:	1c04      	adds	r4, r0, #0
  2fa9aa:	f7ee fd1b 	bl	2e93e4 <_ZN14ScriptCommands11ActorCombatC1EP6Script>
  2fa9ae:	1c20      	adds	r0, r4, #0
  2fa9b0:	bd70      	pop	{r4, r5, r6, pc}
  2fa9b2:	46c0      	nop			(mov r8, r8)
  2fa9b4:	003791ec 	.word	0x003791ec
  2fa9b8:	fff48c28 	.word	0xfff48c28
  2fa9bc:	000007d3 	.word	0x000007d3
