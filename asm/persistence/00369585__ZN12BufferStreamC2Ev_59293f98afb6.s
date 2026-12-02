/* _ZN12BufferStreamC2Ev
 * BufferStream::BufferStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58713
 * Address: 0x00369585  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58713
 * Status: analysis listing
 */

00369584 <_ZN12BufferStreamC2Ev>:
  369584:	b570      	push	{r4, r5, r6, lr}
  369586:	4d0d      	ldr	r5, [pc, #52]	(3695bc <_ZN12BufferStreamC2Ev+0x38>)
  369588:	1c04      	adds	r4, r0, #0
  36958a:	f000 fd4d 	bl	36a028 <_ZN6StreamC2Ev>
  36958e:	4b0c      	ldr	r3, [pc, #48]	(3695c0 <_ZN12BufferStreamC2Ev+0x3c>)
  369590:	447d      	add	r5, pc
  369592:	2281      	movs	r2, #129
  369594:	58eb      	ldr	r3, [r5, r3]
  369596:	00d2      	lsls	r2, r2, #3
  369598:	1c20      	adds	r0, r4, #0
  36959a:	3308      	adds	r3, #8
  36959c:	6023      	str	r3, [r4, #0]
  36959e:	2300      	movs	r3, #0
  3695a0:	50a3      	str	r3, [r4, r2]
  3695a2:	4a08      	ldr	r2, [pc, #32]	(3695c4 <_ZN12BufferStreamC2Ev+0x40>)
  3695a4:	50a3      	str	r3, [r4, r2]
  3695a6:	2282      	movs	r2, #130
  3695a8:	00d2      	lsls	r2, r2, #3
  3695aa:	50a3      	str	r3, [r4, r2]
  3695ac:	4a06      	ldr	r2, [pc, #24]	(3695c8 <_ZN12BufferStreamC2Ev+0x44>)
  3695ae:	50a3      	str	r3, [r4, r2]
  3695b0:	2283      	movs	r2, #131
  3695b2:	00d2      	lsls	r2, r2, #3
  3695b4:	50a3      	str	r3, [r4, r2]
  3695b6:	4a05      	ldr	r2, [pc, #20]	(3695cc <_ZN12BufferStreamC2Ev+0x48>)
  3695b8:	54a3      	strb	r3, [r4, r2]
  3695ba:	bd70      	pop	{r4, r5, r6, pc}
  3695bc:	0030a5f4 	.word	0x0030a5f4
  3695c0:	0000123c 	.word	0x0000123c
  3695c4:	0000040c 	.word	0x0000040c
  3695c8:	00000414 	.word	0x00000414
  3695cc:	0000041c 	.word	0x0000041c
