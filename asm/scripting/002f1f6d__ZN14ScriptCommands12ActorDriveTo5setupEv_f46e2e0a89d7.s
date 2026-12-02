/* _ZN14ScriptCommands12ActorDriveTo5setupEv
 * ScriptCommands::ActorDriveTo::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57093
 * Address: 0x002f1f6d  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57093
 * Status: analysis listing
 */

002f1f6c <_ZN14ScriptCommands12ActorDriveTo5setupEv>:
  2f1f6c:	b570      	push	{r4, r5, r6, lr}
  2f1f6e:	1c04      	adds	r4, r0, #0
  2f1f70:	69e1      	ldr	r1, [r4, #28]
  2f1f72:	6840      	ldr	r0, [r0, #4]
  2f1f74:	f7f5 ff80 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1f78:	6961      	ldr	r1, [r4, #20]
  2f1f7a:	1c05      	adds	r5, r0, #0
  2f1f7c:	6860      	ldr	r0, [r4, #4]
  2f1f7e:	f7f5 ff7b 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1f82:	1e01      	subs	r1, r0, #0
  2f1f84:	d003      	beq.n	2f1f8e <_ZN14ScriptCommands12ActorDriveTo5setupEv+0x22>
  2f1f86:	682b      	ldr	r3, [r5, #0]
  2f1f88:	1c28      	adds	r0, r5, #0
  2f1f8a:	69db      	ldr	r3, [r3, #28]
  2f1f8c:	4798      	blx	r3
  2f1f8e:	4a04      	ldr	r2, [pc, #16]	(2f1fa0 <_ZN14ScriptCommands12ActorDriveTo5setupEv+0x34>)
  2f1f90:	4904      	ldr	r1, [pc, #16]	(2f1fa4 <_ZN14ScriptCommands12ActorDriveTo5setupEv+0x38>)
  2f1f92:	58ab      	ldr	r3, [r5, r2]
  2f1f94:	4019      	ands	r1, r3
  2f1f96:	2380      	movs	r3, #128
  2f1f98:	041b      	lsls	r3, r3, #16
  2f1f9a:	430b      	orrs	r3, r1
  2f1f9c:	50ab      	str	r3, [r5, r2]
  2f1f9e:	bd70      	pop	{r4, r5, r6, pc}
  2f1fa0:	00000584 	.word	0x00000584
  2f1fa4:	ff9fffff 	.word	0xff9fffff
