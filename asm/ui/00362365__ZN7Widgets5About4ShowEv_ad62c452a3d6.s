/* _ZN7Widgets5About4ShowEv
 * Widgets::About::Show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52420
 * Address: 0x00362365  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52420
 * Status: analysis listing
 */

00362364 <_ZN7Widgets5About4ShowEv>:
  362364:	b570      	push	{r4, r5, r6, lr}
  362366:	1c04      	adds	r4, r0, #0
  362368:	4d0e      	ldr	r5, [pc, #56]	(3623a4 <_ZN7Widgets5About4ShowEv+0x40>)
  36236a:	f7ff ff81 	bl	362270 <_ZN10MenuWidget4ShowEv>
  36236e:	6ae1      	ldr	r1, [r4, #44]
  362370:	2300      	movs	r3, #0
  362372:	447d      	add	r5, pc
  362374:	6163      	str	r3, [r4, #20]
  362376:	2900      	cmp	r1, #0
  362378:	d00b      	beq.n	362392 <_ZN7Widgets5About4ShowEv+0x2e>
  36237a:	68a0      	ldr	r0, [r4, #8]
  36237c:	2200      	movs	r2, #0
  36237e:	2301      	movs	r3, #1
  362380:	f04e fb44 	bl	3b0a0c <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib>
  362384:	4a08      	ldr	r2, [pc, #32]	(3623a8 <_ZN7Widgets5About4ShowEv+0x44>)
  362386:	2300      	movs	r3, #0
  362388:	6263      	str	r3, [r4, #36]
  36238a:	62a2      	str	r2, [r4, #40]
  36238c:	2294      	movs	r2, #148
  36238e:	54a3      	strb	r3, [r4, r2]
  362390:	bd70      	pop	{r4, r5, r6, pc}
  362392:	4906      	ldr	r1, [pc, #24]	(3623ac <_ZN7Widgets5About4ShowEv+0x48>)
  362394:	68a0      	ldr	r0, [r4, #8]
  362396:	1869      	adds	r1, r5, r1
  362398:	f04f fa6a 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  36239c:	1c01      	adds	r1, r0, #0
  36239e:	62e0      	str	r0, [r4, #44]
  3623a0:	e7eb      	b.n	36237a <_ZN7Widgets5About4ShowEv+0x16>
  3623a2:	46c0      	nop			(mov r8, r8)
  3623a4:	00311812 	.word	0x00311812
  3623a8:	00000169 	.word	0x00000169
  3623ac:	fff50fc4 	.word	0xfff50fc4
