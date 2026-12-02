/* _ZN7Widgets7Volumes4ShowEv
 * Widgets::Volumes::Show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64542
 * Address: 0x003623e9  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64542
 * Status: analysis listing
 */

003623e8 <_ZN7Widgets7Volumes4ShowEv>:
  3623e8:	b570      	push	{r4, r5, r6, lr}
  3623ea:	4d0c      	ldr	r5, [pc, #48]	(36241c <_ZN7Widgets7Volumes4ShowEv+0x34>)
  3623ec:	1c04      	adds	r4, r0, #0
  3623ee:	f7ff ff3f 	bl	362270 <_ZN10MenuWidget4ShowEv>
  3623f2:	4b0b      	ldr	r3, [pc, #44]	(362420 <_ZN7Widgets7Volumes4ShowEv+0x38>)
  3623f4:	447d      	add	r5, pc
  3623f6:	68a6      	ldr	r6, [r4, #8]
  3623f8:	58eb      	ldr	r3, [r5, r3]
  3623fa:	681b      	ldr	r3, [r3, #0]
  3623fc:	6163      	str	r3, [r4, #20]
  3623fe:	f722 fdcd 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  362402:	f00b ff57 	bl	36e2b4 <_ZNK12SoundManager10canUseIPodEv>
  362406:	4907      	ldr	r1, [pc, #28]	(362424 <_ZN7Widgets7Volumes4ShowEv+0x3c>)
  362408:	1c02      	adds	r2, r0, #0
  36240a:	1c30      	adds	r0, r6, #0
  36240c:	1869      	adds	r1, r5, r1
  36240e:	f04f fa91 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  362412:	6823      	ldr	r3, [r4, #0]
  362414:	1c20      	adds	r0, r4, #0
  362416:	699b      	ldr	r3, [r3, #24]
  362418:	4798      	blx	r3
  36241a:	bd70      	pop	{r4, r5, r6, pc}
  36241c:	00311790 	.word	0x00311790
  362420:	00002c00 	.word	0x00002c00
  362424:	fff50fd8 	.word	0xfff50fd8
