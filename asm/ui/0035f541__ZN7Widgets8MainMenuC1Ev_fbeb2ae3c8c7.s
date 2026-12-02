/* _ZN7Widgets8MainMenuC1Ev
 * Widgets::MainMenu::MainMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46590
 * Address: 0x0035f541  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46590
 * Status: analysis listing
 */

0035f540 <_ZN7Widgets8MainMenuC1Ev>:
  35f540:	b570      	push	{r4, r5, r6, lr}
  35f542:	4d11      	ldr	r5, [pc, #68]	(35f588 <_ZN7Widgets8MainMenuC1Ev+0x48>)
  35f544:	4911      	ldr	r1, [pc, #68]	(35f58c <_ZN7Widgets8MainMenuC1Ev+0x4c>)
  35f546:	1c04      	adds	r4, r0, #0
  35f548:	447d      	add	r5, pc
  35f54a:	1869      	adds	r1, r5, r1
  35f54c:	f7ff ffd2 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f550:	4b0f      	ldr	r3, [pc, #60]	(35f590 <_ZN7Widgets8MainMenuC1Ev+0x50>)
  35f552:	2201      	movs	r2, #1
  35f554:	2120      	movs	r1, #32
  35f556:	58eb      	ldr	r3, [r5, r3]
  35f558:	7622      	strb	r2, [r4, #24]
  35f55a:	3308      	adds	r3, #8
  35f55c:	6023      	str	r3, [r4, #0]
  35f55e:	2304      	movs	r3, #4
  35f560:	6363      	str	r3, [r4, #52]
  35f562:	5462      	strb	r2, [r4, r1]
  35f564:	2301      	movs	r3, #1
  35f566:	2128      	movs	r1, #40
  35f568:	5462      	strb	r2, [r4, r1]
  35f56a:	425b      	negs	r3, r3
  35f56c:	4909      	ldr	r1, [pc, #36]	(35f594 <_ZN7Widgets8MainMenuC1Ev+0x54>)
  35f56e:	6163      	str	r3, [r4, #20]
  35f570:	61e3      	str	r3, [r4, #28]
  35f572:	6263      	str	r3, [r4, #36]
  35f574:	62e3      	str	r3, [r4, #44]
  35f576:	2330      	movs	r3, #48
  35f578:	54e2      	strb	r2, [r4, r3]
  35f57a:	68a0      	ldr	r0, [r4, #8]
  35f57c:	1869      	adds	r1, r5, r1
  35f57e:	2200      	movs	r2, #0
  35f580:	f052 f9d8 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  35f584:	1c20      	adds	r0, r4, #0
  35f586:	bd70      	pop	{r4, r5, r6, pc}
  35f588:	0031463c 	.word	0x0031463c
  35f58c:	fff50460 	.word	0xfff50460
  35f590:	000031cc 	.word	0x000031cc
  35f594:	fff50470 	.word	0xfff50470
