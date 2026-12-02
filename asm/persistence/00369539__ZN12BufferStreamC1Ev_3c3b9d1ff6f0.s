/* _ZN12BufferStreamC1Ev
 * BufferStream::BufferStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60148
 * Address: 0x00369539  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60148
 * Status: analysis listing
 */

00369538 <_ZN12BufferStreamC1Ev>:
  369538:	b570      	push	{r4, r5, r6, lr}
  36953a:	4d0d      	ldr	r5, [pc, #52]	(369570 <_ZN12BufferStreamC1Ev+0x38>)
  36953c:	1c04      	adds	r4, r0, #0
  36953e:	f000 fd73 	bl	36a028 <_ZN6StreamC2Ev>
  369542:	4b0c      	ldr	r3, [pc, #48]	(369574 <_ZN12BufferStreamC1Ev+0x3c>)
  369544:	447d      	add	r5, pc
  369546:	2281      	movs	r2, #129
  369548:	58eb      	ldr	r3, [r5, r3]
  36954a:	00d2      	lsls	r2, r2, #3
  36954c:	1c20      	adds	r0, r4, #0
  36954e:	3308      	adds	r3, #8
  369550:	6023      	str	r3, [r4, #0]
  369552:	2300      	movs	r3, #0
  369554:	50a3      	str	r3, [r4, r2]
  369556:	4a08      	ldr	r2, [pc, #32]	(369578 <_ZN12BufferStreamC1Ev+0x40>)
  369558:	50a3      	str	r3, [r4, r2]
  36955a:	2282      	movs	r2, #130
  36955c:	00d2      	lsls	r2, r2, #3
  36955e:	50a3      	str	r3, [r4, r2]
  369560:	4a06      	ldr	r2, [pc, #24]	(36957c <_ZN12BufferStreamC1Ev+0x44>)
  369562:	50a3      	str	r3, [r4, r2]
  369564:	2283      	movs	r2, #131
  369566:	00d2      	lsls	r2, r2, #3
  369568:	50a3      	str	r3, [r4, r2]
  36956a:	4a05      	ldr	r2, [pc, #20]	(369580 <_ZN12BufferStreamC1Ev+0x48>)
  36956c:	54a3      	strb	r3, [r4, r2]
  36956e:	bd70      	pop	{r4, r5, r6, pc}
  369570:	0030a640 	.word	0x0030a640
  369574:	0000123c 	.word	0x0000123c
  369578:	0000040c 	.word	0x0000040c
  36957c:	00000414 	.word	0x00000414
  369580:	0000041c 	.word	0x0000041c
