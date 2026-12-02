/* _ZN14ScriptCommands13ActorSetAnim26createEP6Script
 * ScriptCommands::ActorSetAnim2::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71818
 * Address: 0x002faf15  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71818
 * Status: analysis listing
 */

002faf14 <_ZN14ScriptCommands13ActorSetAnim26createEP6Script>:
  2faf14:	b570      	push	{r4, r5, r6, lr}
  2faf16:	4b08      	ldr	r3, [pc, #32]	(2faf38 <_ZN14ScriptCommands13ActorSetAnim26createEP6Script+0x24>)
  2faf18:	4908      	ldr	r1, [pc, #32]	(2faf3c <_ZN14ScriptCommands13ActorSetAnim26createEP6Script+0x28>)
  2faf1a:	1c05      	adds	r5, r0, #0
  2faf1c:	447b      	add	r3, pc
  2faf1e:	1859      	adds	r1, r3, r1
  2faf20:	4a07      	ldr	r2, [pc, #28]	(2faf40 <_ZN14ScriptCommands13ActorSetAnim26createEP6Script+0x2c>)
  2faf22:	2020      	movs	r0, #32
  2faf24:	2301      	movs	r3, #1
  2faf26:	f786 fafb 	bl	281520 <_Z11CustomAllocjPKcii>
  2faf2a:	1c29      	adds	r1, r5, #0
  2faf2c:	1c04      	adds	r4, r0, #0
  2faf2e:	f7ed fdf7 	bl	2e8b20 <_ZN14ScriptCommands13ActorSetAnim2C1EP6Script>
  2faf32:	1c20      	adds	r0, r4, #0
  2faf34:	bd70      	pop	{r4, r5, r6, pc}
  2faf36:	46c0      	nop			(mov r8, r8)
  2faf38:	00378c68 	.word	0x00378c68
  2faf3c:	fff48c28 	.word	0xfff48c28
  2faf40:	0000049d 	.word	0x0000049d
