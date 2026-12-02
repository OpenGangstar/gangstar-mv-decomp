/* _ZN7Widgets9MapLegend4ShowEv
 * Widgets::MapLegend::Show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66135
 * Address: 0x00362441  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66135
 * Status: analysis listing
 */

00362440 <_ZN7Widgets9MapLegend4ShowEv>:
  362440:	b570      	push	{r4, r5, r6, lr}
  362442:	1c05      	adds	r5, r0, #0
  362444:	f7ff ff14 	bl	362270 <_ZN10MenuWidget4ShowEv>
  362448:	2334      	movs	r3, #52
  36244a:	4c13      	ldr	r4, [pc, #76]	(362498 <_ZN7Widgets9MapLegend4ShowEv+0x58>)
  36244c:	5ceb      	ldrb	r3, [r5, r3]
  36244e:	68a8      	ldr	r0, [r5, #8]
  362450:	447c      	add	r4, pc
  362452:	6869      	ldr	r1, [r5, #4]
  362454:	2b00      	cmp	r3, #0
  362456:	d111      	bne.n	36247c <_ZN7Widgets9MapLegend4ShowEv+0x3c>
  362458:	4a10      	ldr	r2, [pc, #64]	(36249c <_ZN7Widgets9MapLegend4ShowEv+0x5c>)
  36245a:	2300      	movs	r3, #0
  36245c:	18a2      	adds	r2, r4, r2
  36245e:	f051 f8d7 	bl	3b3610 <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEPKcb>
  362462:	2334      	movs	r3, #52
  362464:	5ceb      	ldrb	r3, [r5, r3]
  362466:	68a8      	ldr	r0, [r5, #8]
  362468:	2b00      	cmp	r3, #0
  36246a:	d111      	bne.n	362490 <_ZN7Widgets9MapLegend4ShowEv+0x50>
  36246c:	4a0b      	ldr	r2, [pc, #44]	(36249c <_ZN7Widgets9MapLegend4ShowEv+0x5c>)
  36246e:	18a2      	adds	r2, r4, r2
  362470:	490b      	ldr	r1, [pc, #44]	(3624a0 <_ZN7Widgets9MapLegend4ShowEv+0x60>)
  362472:	2300      	movs	r3, #0
  362474:	1861      	adds	r1, r4, r1
  362476:	f051 f963 	bl	3b3740 <_ZN8RenderFX9GotoFrameEPKcS1_b>
  36247a:	bd70      	pop	{r4, r5, r6, pc}
  36247c:	4a09      	ldr	r2, [pc, #36]	(3624a4 <_ZN7Widgets9MapLegend4ShowEv+0x64>)
  36247e:	2300      	movs	r3, #0
  362480:	18a2      	adds	r2, r4, r2
  362482:	f051 f8c5 	bl	3b3610 <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEPKcb>
  362486:	2334      	movs	r3, #52
  362488:	5ceb      	ldrb	r3, [r5, r3]
  36248a:	68a8      	ldr	r0, [r5, #8]
  36248c:	2b00      	cmp	r3, #0
  36248e:	d0ed      	beq.n	36246c <_ZN7Widgets9MapLegend4ShowEv+0x2c>
  362490:	4a04      	ldr	r2, [pc, #16]	(3624a4 <_ZN7Widgets9MapLegend4ShowEv+0x64>)
  362492:	18a2      	adds	r2, r4, r2
  362494:	e7ec      	b.n	362470 <_ZN7Widgets9MapLegend4ShowEv+0x30>
  362496:	46c0      	nop			(mov r8, r8)
  362498:	00311734 	.word	0x00311734
  36249c:	fff50eb0 	.word	0xfff50eb0
  3624a0:	fff50ec0 	.word	0xfff50ec0
  3624a4:	fff50eb8 	.word	0xfff50eb8
