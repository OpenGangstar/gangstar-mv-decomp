/* _ZN14ScriptCommands11ActorWalkTo5setupEv
 * ScriptCommands::ActorWalkTo::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69652
 * Address: 0x002f1f31  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69652
 * Status: analysis listing
 */

002f1f30 <_ZN14ScriptCommands11ActorWalkTo5setupEv>:
  2f1f30:	b570      	push	{r4, r5, r6, lr}
  2f1f32:	1c04      	adds	r4, r0, #0
  2f1f34:	69e1      	ldr	r1, [r4, #28]
  2f1f36:	6840      	ldr	r0, [r0, #4]
  2f1f38:	f7f5 ff9e 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1f3c:	6961      	ldr	r1, [r4, #20]
  2f1f3e:	1c05      	adds	r5, r0, #0
  2f1f40:	6860      	ldr	r0, [r4, #4]
  2f1f42:	f7f5 ff99 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1f46:	1e01      	subs	r1, r0, #0
  2f1f48:	d003      	beq.n	2f1f52 <_ZN14ScriptCommands11ActorWalkTo5setupEv+0x22>
  2f1f4a:	682b      	ldr	r3, [r5, #0]
  2f1f4c:	1c28      	adds	r0, r5, #0
  2f1f4e:	69db      	ldr	r3, [r3, #28]
  2f1f50:	4798      	blx	r3
  2f1f52:	4a04      	ldr	r2, [pc, #16]	(2f1f64 <_ZN14ScriptCommands11ActorWalkTo5setupEv+0x34>)
  2f1f54:	4904      	ldr	r1, [pc, #16]	(2f1f68 <_ZN14ScriptCommands11ActorWalkTo5setupEv+0x38>)
  2f1f56:	58ab      	ldr	r3, [r5, r2]
  2f1f58:	4019      	ands	r1, r3
  2f1f5a:	2380      	movs	r3, #128
  2f1f5c:	039b      	lsls	r3, r3, #14
  2f1f5e:	430b      	orrs	r3, r1
  2f1f60:	50ab      	str	r3, [r5, r2]
  2f1f62:	bd70      	pop	{r4, r5, r6, pc}
  2f1f64:	00000584 	.word	0x00000584
  2f1f68:	ff3fffff 	.word	0xff3fffff
