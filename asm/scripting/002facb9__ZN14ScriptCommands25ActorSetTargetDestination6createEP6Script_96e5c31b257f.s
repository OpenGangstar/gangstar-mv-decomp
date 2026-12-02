/* _ZN14ScriptCommands25ActorSetTargetDestination6createEP6Script
 * ScriptCommands::ActorSetTargetDestination::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65528
 * Address: 0x002facb9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65528
 * Status: analysis listing
 */

002facb8 <_ZN14ScriptCommands25ActorSetTargetDestination6createEP6Script>:
  2facb8:	b570      	push	{r4, r5, r6, lr}
  2facba:	4b08      	ldr	r3, [pc, #32]	(2facdc <_ZN14ScriptCommands25ActorSetTargetDestination6createEP6Script+0x24>)
  2facbc:	4908      	ldr	r1, [pc, #32]	(2face0 <_ZN14ScriptCommands25ActorSetTargetDestination6createEP6Script+0x28>)
  2facbe:	22d3      	movs	r2, #211
  2facc0:	447b      	add	r3, pc
  2facc2:	1c05      	adds	r5, r0, #0
  2facc4:	1859      	adds	r1, r3, r1
  2facc6:	00d2      	lsls	r2, r2, #3
  2facc8:	2018      	movs	r0, #24
  2facca:	2301      	movs	r3, #1
  2faccc:	f786 fc28 	bl	281520 <_Z11CustomAllocjPKcii>
  2facd0:	1c29      	adds	r1, r5, #0
  2facd2:	1c04      	adds	r4, r0, #0
  2facd4:	f7ee f922 	bl	2e8f1c <_ZN14ScriptCommands25ActorSetTargetDestinationC1EP6Script>
  2facd8:	1c20      	adds	r0, r4, #0
  2facda:	bd70      	pop	{r4, r5, r6, pc}
  2facdc:	00378ec4 	.word	0x00378ec4
  2face0:	fff48c28 	.word	0xfff48c28
