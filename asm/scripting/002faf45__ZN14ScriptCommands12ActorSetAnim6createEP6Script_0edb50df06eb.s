/* _ZN14ScriptCommands12ActorSetAnim6createEP6Script
 * ScriptCommands::ActorSetAnim::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54186
 * Address: 0x002faf45  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54186
 * Status: analysis listing
 */

002faf44 <_ZN14ScriptCommands12ActorSetAnim6createEP6Script>:
  2faf44:	b570      	push	{r4, r5, r6, lr}
  2faf46:	4b08      	ldr	r3, [pc, #32]	(2faf68 <_ZN14ScriptCommands12ActorSetAnim6createEP6Script+0x24>)
  2faf48:	4908      	ldr	r1, [pc, #32]	(2faf6c <_ZN14ScriptCommands12ActorSetAnim6createEP6Script+0x28>)
  2faf4a:	1c05      	adds	r5, r0, #0
  2faf4c:	447b      	add	r3, pc
  2faf4e:	1859      	adds	r1, r3, r1
  2faf50:	4a07      	ldr	r2, [pc, #28]	(2faf70 <_ZN14ScriptCommands12ActorSetAnim6createEP6Script+0x2c>)
  2faf52:	2024      	movs	r0, #36
  2faf54:	2301      	movs	r3, #1
  2faf56:	f786 fae3 	bl	281520 <_Z11CustomAllocjPKcii>
  2faf5a:	1c29      	adds	r1, r5, #0
  2faf5c:	1c04      	adds	r4, r0, #0
  2faf5e:	f7ed fdbb 	bl	2e8ad8 <_ZN14ScriptCommands12ActorSetAnimC1EP6Script>
  2faf62:	1c20      	adds	r0, r4, #0
  2faf64:	bd70      	pop	{r4, r5, r6, pc}
  2faf66:	46c0      	nop			(mov r8, r8)
  2faf68:	00378c38 	.word	0x00378c38
  2faf6c:	fff48c28 	.word	0xfff48c28
  2faf70:	00000487 	.word	0x00000487
