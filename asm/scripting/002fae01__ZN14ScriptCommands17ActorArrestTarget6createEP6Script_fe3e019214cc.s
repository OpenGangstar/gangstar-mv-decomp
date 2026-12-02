/* _ZN14ScriptCommands17ActorArrestTarget6createEP6Script
 * ScriptCommands::ActorArrestTarget::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66883
 * Address: 0x002fae01  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66883
 * Status: analysis listing
 */

002fae00 <_ZN14ScriptCommands17ActorArrestTarget6createEP6Script>:
  2fae00:	b570      	push	{r4, r5, r6, lr}
  2fae02:	4b08      	ldr	r3, [pc, #32]	(2fae24 <_ZN14ScriptCommands17ActorArrestTarget6createEP6Script+0x24>)
  2fae04:	4908      	ldr	r1, [pc, #32]	(2fae28 <_ZN14ScriptCommands17ActorArrestTarget6createEP6Script+0x28>)
  2fae06:	1c05      	adds	r5, r0, #0
  2fae08:	447b      	add	r3, pc
  2fae0a:	1859      	adds	r1, r3, r1
  2fae0c:	4a07      	ldr	r2, [pc, #28]	(2fae2c <_ZN14ScriptCommands17ActorArrestTarget6createEP6Script+0x2c>)
  2fae0e:	2018      	movs	r0, #24
  2fae10:	2301      	movs	r3, #1
  2fae12:	f786 fb85 	bl	281520 <_Z11CustomAllocjPKcii>
  2fae16:	1c29      	adds	r1, r5, #0
  2fae18:	1c04      	adds	r4, r0, #0
  2fae1a:	f7ed ff59 	bl	2e8cd0 <_ZN14ScriptCommands17ActorArrestTargetC1EP6Script>
  2fae1e:	1c20      	adds	r0, r4, #0
  2fae20:	bd70      	pop	{r4, r5, r6, pc}
  2fae22:	46c0      	nop			(mov r8, r8)
  2fae24:	00378d7c 	.word	0x00378d7c
  2fae28:	fff48c28 	.word	0xfff48c28
  2fae2c:	00000553 	.word	0x00000553
