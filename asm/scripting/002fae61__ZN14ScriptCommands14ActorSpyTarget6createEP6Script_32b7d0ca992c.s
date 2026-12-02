/* _ZN14ScriptCommands14ActorSpyTarget6createEP6Script
 * ScriptCommands::ActorSpyTarget::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62739
 * Address: 0x002fae61  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62739
 * Status: analysis listing
 */

002fae60 <_ZN14ScriptCommands14ActorSpyTarget6createEP6Script>:
  2fae60:	b570      	push	{r4, r5, r6, lr}
  2fae62:	4b08      	ldr	r3, [pc, #32]	(2fae84 <_ZN14ScriptCommands14ActorSpyTarget6createEP6Script+0x24>)
  2fae64:	4908      	ldr	r1, [pc, #32]	(2fae88 <_ZN14ScriptCommands14ActorSpyTarget6createEP6Script+0x28>)
  2fae66:	22a7      	movs	r2, #167
  2fae68:	447b      	add	r3, pc
  2fae6a:	1c05      	adds	r5, r0, #0
  2fae6c:	1859      	adds	r1, r3, r1
  2fae6e:	00d2      	lsls	r2, r2, #3
  2fae70:	2020      	movs	r0, #32
  2fae72:	2301      	movs	r3, #1
  2fae74:	f786 fb54 	bl	281520 <_Z11CustomAllocjPKcii>
  2fae78:	1c29      	adds	r1, r5, #0
  2fae7a:	1c04      	adds	r4, r0, #0
  2fae7c:	f7ed fee0 	bl	2e8c40 <_ZN14ScriptCommands14ActorSpyTargetC1EP6Script>
  2fae80:	1c20      	adds	r0, r4, #0
  2fae82:	bd70      	pop	{r4, r5, r6, pc}
  2fae84:	00378d1c 	.word	0x00378d1c
  2fae88:	fff48c28 	.word	0xfff48c28
