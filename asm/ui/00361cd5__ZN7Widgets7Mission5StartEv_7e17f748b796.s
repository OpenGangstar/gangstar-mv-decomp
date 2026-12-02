/* _ZN7Widgets7Mission5StartEv
 * Widgets::Mission::Start()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58690
 * Address: 0x00361cd5  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58690
 * Status: analysis listing
 */

00361cd4 <_ZN7Widgets7Mission5StartEv>:
  361cd4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  361cd6:	1c06      	adds	r6, r0, #0
  361cd8:	6940      	ldr	r0, [r0, #20]
  361cda:	4f18      	ldr	r7, [pc, #96]	(361d3c <_ZN7Widgets7Mission5StartEv+0x68>)
  361cdc:	2100      	movs	r1, #0
  361cde:	61b0      	str	r0, [r6, #24]
  361ce0:	447f      	add	r7, pc
  361ce2:	1c4d      	adds	r5, r1, #1
  361ce4:	f785 ff54 	bl	2e7b90 <_ZNK6Script11peekCommandEi>
  361ce8:	6803      	ldr	r3, [r0, #0]
  361cea:	1c04      	adds	r4, r0, #0
  361cec:	69db      	ldr	r3, [r3, #28]
  361cee:	4798      	blx	r3
  361cf0:	288e      	cmp	r0, #142
  361cf2:	d00f      	beq.n	361d14 <_ZN7Widgets7Mission5StartEv+0x40>
  361cf4:	6823      	ldr	r3, [r4, #0]
  361cf6:	1c20      	adds	r0, r4, #0
  361cf8:	69db      	ldr	r3, [r3, #28]
  361cfa:	4798      	blx	r3
  361cfc:	288e      	cmp	r0, #142
  361cfe:	d102      	bne.n	361d06 <_ZN7Widgets7Mission5StartEv+0x32>
  361d00:	1c29      	adds	r1, r5, #0
  361d02:	6970      	ldr	r0, [r6, #20]
  361d04:	e7ed      	b.n	361ce2 <_ZN7Widgets7Mission5StartEv+0xe>
  361d06:	6823      	ldr	r3, [r4, #0]
  361d08:	1c20      	adds	r0, r4, #0
  361d0a:	69db      	ldr	r3, [r3, #28]
  361d0c:	4798      	blx	r3
  361d0e:	28a7      	cmp	r0, #167
  361d10:	d0f6      	beq.n	361d00 <_ZN7Widgets7Mission5StartEv+0x2c>
  361d12:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  361d14:	1c20      	adds	r0, r4, #0
  361d16:	f788 ff37 	bl	2eab88 <_ZNK14ScriptCommands19StoryWaitCheckpoint17getCheckpointNameEv>
  361d1a:	f7a6 f941 	bl	307fa0 <_ZN13ScriptManager10findObjectEPKc>
  361d1e:	1e01      	subs	r1, r0, #0
  361d20:	d0e8      	beq.n	361cf4 <_ZN7Widgets7Mission5StartEv+0x20>
  361d22:	4b07      	ldr	r3, [pc, #28]	(361d40 <_ZN7Widgets7Mission5StartEv+0x6c>)
  361d24:	58fb      	ldr	r3, [r7, r3]
  361d26:	6818      	ldr	r0, [r3, #0]
  361d28:	6803      	ldr	r3, [r0, #0]
  361d2a:	6e5b      	ldr	r3, [r3, #100]
  361d2c:	4798      	blx	r3
  361d2e:	f738 fc03 	bl	29a538 <_ZN12GSInGameMenu10skipFadeInEv>
  361d32:	f76c f811 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  361d36:	f76c f923 	bl	2cdf80 <_ZN12StoryManager18missionSkipFadeOutEv>
  361d3a:	e7ea      	b.n	361d12 <_ZN7Widgets7Mission5StartEv+0x3e>
  361d3c:	00311ea4 	.word	0x00311ea4
  361d40:	00002844 	.word	0x00002844
