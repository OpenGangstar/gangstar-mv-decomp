/* _ZN14ScriptCommands15ActorStayWithin6createEP6Script
 * ScriptCommands::ActorStayWithin::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51932
 * Address: 0x002fae31  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51932
 * Status: analysis listing
 */

002fae30 <_ZN14ScriptCommands15ActorStayWithin6createEP6Script>:
  2fae30:	b570      	push	{r4, r5, r6, lr}
  2fae32:	4b08      	ldr	r3, [pc, #32]	(2fae54 <_ZN14ScriptCommands15ActorStayWithin6createEP6Script+0x24>)
  2fae34:	4908      	ldr	r1, [pc, #32]	(2fae58 <_ZN14ScriptCommands15ActorStayWithin6createEP6Script+0x28>)
  2fae36:	1c05      	adds	r5, r0, #0
  2fae38:	447b      	add	r3, pc
  2fae3a:	1859      	adds	r1, r3, r1
  2fae3c:	4a07      	ldr	r2, [pc, #28]	(2fae5c <_ZN14ScriptCommands15ActorStayWithin6createEP6Script+0x2c>)
  2fae3e:	2020      	movs	r0, #32
  2fae40:	2301      	movs	r3, #1
  2fae42:	f786 fb6d 	bl	281520 <_Z11CustomAllocjPKcii>
  2fae46:	1c29      	adds	r1, r5, #0
  2fae48:	1c04      	adds	r4, r0, #0
  2fae4a:	f7ed ff1d 	bl	2e8c88 <_ZN14ScriptCommands15ActorStayWithinC1EP6Script>
  2fae4e:	1c20      	adds	r0, r4, #0
  2fae50:	bd70      	pop	{r4, r5, r6, pc}
  2fae52:	46c0      	nop			(mov r8, r8)
  2fae54:	00378d4c 	.word	0x00378d4c
  2fae58:	fff48c28 	.word	0xfff48c28
  2fae5c:	00000545 	.word	0x00000545
