/* _ZN14ScriptCommands15ActorWaitAndSet6createEP6Script
 * ScriptCommands::ActorWaitAndSet::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56866
 * Address: 0x002fada1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56866
 * Status: analysis listing
 */

002fada0 <_ZN14ScriptCommands15ActorWaitAndSet6createEP6Script>:
  2fada0:	b570      	push	{r4, r5, r6, lr}
  2fada2:	4b08      	ldr	r3, [pc, #32]	(2fadc4 <_ZN14ScriptCommands15ActorWaitAndSet6createEP6Script+0x24>)
  2fada4:	4908      	ldr	r1, [pc, #32]	(2fadc8 <_ZN14ScriptCommands15ActorWaitAndSet6createEP6Script+0x28>)
  2fada6:	1c05      	adds	r5, r0, #0
  2fada8:	447b      	add	r3, pc
  2fadaa:	1859      	adds	r1, r3, r1
  2fadac:	4a07      	ldr	r2, [pc, #28]	(2fadcc <_ZN14ScriptCommands15ActorWaitAndSet6createEP6Script+0x2c>)
  2fadae:	2028      	movs	r0, #40
  2fadb0:	2301      	movs	r3, #1
  2fadb2:	f786 fbb5 	bl	281520 <_Z11CustomAllocjPKcii>
  2fadb6:	1c29      	adds	r1, r5, #0
  2fadb8:	1c04      	adds	r4, r0, #0
  2fadba:	f7ed ffd5 	bl	2e8d68 <_ZN14ScriptCommands15ActorWaitAndSetC1EP6Script>
  2fadbe:	1c20      	adds	r0, r4, #0
  2fadc0:	bd70      	pop	{r4, r5, r6, pc}
  2fadc2:	46c0      	nop			(mov r8, r8)
  2fadc4:	00378ddc 	.word	0x00378ddc
  2fadc8:	fff48c28 	.word	0xfff48c28
  2fadcc:	00000625 	.word	0x00000625
