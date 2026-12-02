/* _ZN14ScriptCommands13ActorShutdown5setupEv
 * ScriptCommands::ActorShutdown::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70210
 * Address: 0x002f9dcd  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70210
 * Status: analysis listing
 */

002f9dcc <_ZN14ScriptCommands13ActorShutdown5setupEv>:
  2f9dcc:	b570      	push	{r4, r5, r6, lr}
  2f9dce:	1c03      	adds	r3, r0, #0
  2f9dd0:	6959      	ldr	r1, [r3, #20]
  2f9dd2:	6840      	ldr	r0, [r0, #4]
  2f9dd4:	f7ee f850 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f9dd8:	4b0a      	ldr	r3, [pc, #40]	(2f9e04 <_ZN14ScriptCommands13ActorShutdown5setupEv+0x38>)
  2f9dda:	1c04      	adds	r4, r0, #0
  2f9ddc:	58c3      	ldr	r3, [r0, r3]
  2f9dde:	055a      	lsls	r2, r3, #21
  2f9de0:	d400      	bmi.n	2f9de4 <_ZN14ScriptCommands13ActorShutdown5setupEv+0x18>
  2f9de2:	bd70      	pop	{r4, r5, r6, pc}
  2f9de4:	6803      	ldr	r3, [r0, #0]
  2f9de6:	2586      	movs	r5, #134
  2f9de8:	006d      	lsls	r5, r5, #1
  2f9dea:	595b      	ldr	r3, [r3, r5]
  2f9dec:	4798      	blx	r3
  2f9dee:	2800      	cmp	r0, #0
  2f9df0:	d0f7      	beq.n	2f9de2 <_ZN14ScriptCommands13ActorShutdown5setupEv+0x16>
  2f9df2:	6823      	ldr	r3, [r4, #0]
  2f9df4:	1c20      	adds	r0, r4, #0
  2f9df6:	595b      	ldr	r3, [r3, r5]
  2f9df8:	4798      	blx	r3
  2f9dfa:	21fe      	movs	r1, #254
  2f9dfc:	0589      	lsls	r1, r1, #22
  2f9dfe:	f04b ffeb 	bl	345dd8 <_ZN7Vehicle5brakeEf>
  2f9e02:	e7ee      	b.n	2f9de2 <_ZN14ScriptCommands13ActorShutdown5setupEv+0x16>
  2f9e04:	00000584 	.word	0x00000584
