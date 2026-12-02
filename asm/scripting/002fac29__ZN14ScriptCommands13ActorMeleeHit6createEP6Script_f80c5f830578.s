/* _ZN14ScriptCommands13ActorMeleeHit6createEP6Script
 * ScriptCommands::ActorMeleeHit::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62770
 * Address: 0x002fac29  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62770
 * Status: analysis listing
 */

002fac28 <_ZN14ScriptCommands13ActorMeleeHit6createEP6Script>:
  2fac28:	b570      	push	{r4, r5, r6, lr}
  2fac2a:	4b08      	ldr	r3, [pc, #32]	(2fac4c <_ZN14ScriptCommands13ActorMeleeHit6createEP6Script+0x24>)
  2fac2c:	4908      	ldr	r1, [pc, #32]	(2fac50 <_ZN14ScriptCommands13ActorMeleeHit6createEP6Script+0x28>)
  2fac2e:	1c05      	adds	r5, r0, #0
  2fac30:	447b      	add	r3, pc
  2fac32:	1859      	adds	r1, r3, r1
  2fac34:	4a07      	ldr	r2, [pc, #28]	(2fac54 <_ZN14ScriptCommands13ActorMeleeHit6createEP6Script+0x2c>)
  2fac36:	2018      	movs	r0, #24
  2fac38:	2301      	movs	r3, #1
  2fac3a:	f786 fc71 	bl	281520 <_Z11CustomAllocjPKcii>
  2fac3e:	1c29      	adds	r1, r5, #0
  2fac40:	1c04      	adds	r4, r0, #0
  2fac42:	f7ee f9d7 	bl	2e8ff4 <_ZN14ScriptCommands13ActorMeleeHitC1EP6Script>
  2fac46:	1c20      	adds	r0, r4, #0
  2fac48:	bd70      	pop	{r4, r5, r6, pc}
  2fac4a:	46c0      	nop			(mov r8, r8)
  2fac4c:	00378f54 	.word	0x00378f54
  2fac50:	fff48c28 	.word	0xfff48c28
  2fac54:	000006c5 	.word	0x000006c5
