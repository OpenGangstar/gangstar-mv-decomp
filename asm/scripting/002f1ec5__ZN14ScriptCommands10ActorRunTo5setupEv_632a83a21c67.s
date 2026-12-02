/* _ZN14ScriptCommands10ActorRunTo5setupEv
 * ScriptCommands::ActorRunTo::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66703
 * Address: 0x002f1ec5  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66703
 * Status: analysis listing
 */

002f1ec4 <_ZN14ScriptCommands10ActorRunTo5setupEv>:
  2f1ec4:	b570      	push	{r4, r5, r6, lr}
  2f1ec6:	1c04      	adds	r4, r0, #0
  2f1ec8:	69e1      	ldr	r1, [r4, #28]
  2f1eca:	6840      	ldr	r0, [r0, #4]
  2f1ecc:	f7f5 ffd4 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1ed0:	6961      	ldr	r1, [r4, #20]
  2f1ed2:	1c05      	adds	r5, r0, #0
  2f1ed4:	6860      	ldr	r0, [r4, #4]
  2f1ed6:	f7f5 ffcf 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1eda:	1e01      	subs	r1, r0, #0
  2f1edc:	d003      	beq.n	2f1ee6 <_ZN14ScriptCommands10ActorRunTo5setupEv+0x22>
  2f1ede:	682b      	ldr	r3, [r5, #0]
  2f1ee0:	1c28      	adds	r0, r5, #0
  2f1ee2:	69db      	ldr	r3, [r3, #28]
  2f1ee4:	4798      	blx	r3
  2f1ee6:	4a04      	ldr	r2, [pc, #16]	(2f1ef8 <_ZN14ScriptCommands10ActorRunTo5setupEv+0x34>)
  2f1ee8:	4904      	ldr	r1, [pc, #16]	(2f1efc <_ZN14ScriptCommands10ActorRunTo5setupEv+0x38>)
  2f1eea:	58ab      	ldr	r3, [r5, r2]
  2f1eec:	4019      	ands	r1, r3
  2f1eee:	2380      	movs	r3, #128
  2f1ef0:	03db      	lsls	r3, r3, #15
  2f1ef2:	430b      	orrs	r3, r1
  2f1ef4:	50ab      	str	r3, [r5, r2]
  2f1ef6:	bd70      	pop	{r4, r5, r6, pc}
  2f1ef8:	00000584 	.word	0x00000584
  2f1efc:	ff5fffff 	.word	0xff5fffff
