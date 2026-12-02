/* _ZN7Widgets8MainMenuC2Ev
 * Widgets::MainMenu::MainMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68779
 * Address: 0x0035f599  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68779
 * Status: analysis listing
 */

0035f598 <_ZN7Widgets8MainMenuC2Ev>:
  35f598:	b570      	push	{r4, r5, r6, lr}
  35f59a:	4d11      	ldr	r5, [pc, #68]	(35f5e0 <_ZN7Widgets8MainMenuC2Ev+0x48>)
  35f59c:	4911      	ldr	r1, [pc, #68]	(35f5e4 <_ZN7Widgets8MainMenuC2Ev+0x4c>)
  35f59e:	1c04      	adds	r4, r0, #0
  35f5a0:	447d      	add	r5, pc
  35f5a2:	1869      	adds	r1, r5, r1
  35f5a4:	f7ff ffa6 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f5a8:	4b0f      	ldr	r3, [pc, #60]	(35f5e8 <_ZN7Widgets8MainMenuC2Ev+0x50>)
  35f5aa:	2201      	movs	r2, #1
  35f5ac:	2120      	movs	r1, #32
  35f5ae:	58eb      	ldr	r3, [r5, r3]
  35f5b0:	7622      	strb	r2, [r4, #24]
  35f5b2:	3308      	adds	r3, #8
  35f5b4:	6023      	str	r3, [r4, #0]
  35f5b6:	2304      	movs	r3, #4
  35f5b8:	6363      	str	r3, [r4, #52]
  35f5ba:	5462      	strb	r2, [r4, r1]
  35f5bc:	2301      	movs	r3, #1
  35f5be:	2128      	movs	r1, #40
  35f5c0:	5462      	strb	r2, [r4, r1]
  35f5c2:	425b      	negs	r3, r3
  35f5c4:	4909      	ldr	r1, [pc, #36]	(35f5ec <_ZN7Widgets8MainMenuC2Ev+0x54>)
  35f5c6:	6163      	str	r3, [r4, #20]
  35f5c8:	61e3      	str	r3, [r4, #28]
  35f5ca:	6263      	str	r3, [r4, #36]
  35f5cc:	62e3      	str	r3, [r4, #44]
  35f5ce:	2330      	movs	r3, #48
  35f5d0:	54e2      	strb	r2, [r4, r3]
  35f5d2:	68a0      	ldr	r0, [r4, #8]
  35f5d4:	1869      	adds	r1, r5, r1
  35f5d6:	2200      	movs	r2, #0
  35f5d8:	f052 f9ac 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  35f5dc:	1c20      	adds	r0, r4, #0
  35f5de:	bd70      	pop	{r4, r5, r6, pc}
  35f5e0:	003145e4 	.word	0x003145e4
  35f5e4:	fff50460 	.word	0xfff50460
  35f5e8:	000031cc 	.word	0x000031cc
  35f5ec:	fff50470 	.word	0xfff50470
