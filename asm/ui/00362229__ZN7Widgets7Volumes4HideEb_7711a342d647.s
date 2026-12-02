/* _ZN7Widgets7Volumes4HideEb
 * Widgets::Volumes::Hide(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49216
 * Address: 0x00362229  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49216
 * Status: analysis listing
 */

00362228 <_ZN7Widgets7Volumes4HideEb>:
  362228:	b570      	push	{r4, r5, r6, lr}
  36222a:	4b0f      	ldr	r3, [pc, #60]	(362268 <_ZN7Widgets7Volumes4HideEb+0x40>)
  36222c:	4a0f      	ldr	r2, [pc, #60]	(36226c <_ZN7Widgets7Volumes4HideEb+0x44>)
  36222e:	1c04      	adds	r4, r0, #0
  362230:	447b      	add	r3, pc
  362232:	589d      	ldr	r5, [r3, r2]
  362234:	6942      	ldr	r2, [r0, #20]
  362236:	1c0e      	adds	r6, r1, #0
  362238:	682b      	ldr	r3, [r5, #0]
  36223a:	429a      	cmp	r2, r3
  36223c:	d00a      	beq.n	362254 <_ZN7Widgets7Volumes4HideEb+0x2c>
  36223e:	3302      	adds	r3, #2
  362240:	d00d      	beq.n	36225e <_ZN7Widgets7Volumes4HideEb+0x36>
  362242:	f722 feab 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  362246:	f00c f827 	bl	36e298 <_ZN12SoundManager12useIPodRadioEv>
  36224a:	f722 fea7 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  36224e:	6829      	ldr	r1, [r5, #0]
  362250:	f00c f840 	bl	36e2d4 <_ZN12SoundManager11setPlaylistEi>
  362254:	1c31      	adds	r1, r6, #0
  362256:	1c20      	adds	r0, r4, #0
  362258:	f7ff ffca 	bl	3621f0 <_ZN10MenuWidget4HideEb>
  36225c:	bd70      	pop	{r4, r5, r6, pc}
  36225e:	f722 fe9d 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  362262:	f00c f81b 	bl	36e29c <_ZN12SoundManager15useBuiltInRadioEv>
  362266:	e7f5      	b.n	362254 <_ZN7Widgets7Volumes4HideEb+0x2c>
  362268:	00311954 	.word	0x00311954
  36226c:	00002c00 	.word	0x00002c00
