/* _ZN12BufferStreamC2EiiPv
 * BufferStream::BufferStream(int, int, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67118
 * Address: 0x00369411  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67118
 * Status: analysis listing
 */

00369410 <_ZN12BufferStreamC2EiiPv>:
  369410:	b5f0      	push	{r4, r5, r6, r7, lr}
  369412:	4647      	mov	r7, r8
  369414:	b480      	push	{r7}
  369416:	4d10      	ldr	r5, [pc, #64]	(369458 <_ZN12BufferStreamC2EiiPv+0x48>)
  369418:	1c04      	adds	r4, r0, #0
  36941a:	1c17      	adds	r7, r2, #0
  36941c:	4698      	mov	r8, r3
  36941e:	1c0e      	adds	r6, r1, #0
  369420:	f000 fe02 	bl	36a028 <_ZN6StreamC2Ev>
  369424:	4b0d      	ldr	r3, [pc, #52]	(36945c <_ZN12BufferStreamC2EiiPv+0x4c>)
  369426:	447d      	add	r5, pc
  369428:	2200      	movs	r2, #0
  36942a:	58eb      	ldr	r3, [r5, r3]
  36942c:	1c20      	adds	r0, r4, #0
  36942e:	1c31      	adds	r1, r6, #0
  369430:	3308      	adds	r3, #8
  369432:	6023      	str	r3, [r4, #0]
  369434:	4b0a      	ldr	r3, [pc, #40]	(369460 <_ZN12BufferStreamC2EiiPv+0x50>)
  369436:	50e2      	str	r2, [r4, r3]
  369438:	3308      	adds	r3, #8
  36943a:	50e2      	str	r2, [r4, r3]
  36943c:	2383      	movs	r3, #131
  36943e:	00db      	lsls	r3, r3, #3
  369440:	50e2      	str	r2, [r4, r3]
  369442:	4b08      	ldr	r3, [pc, #32]	(369464 <_ZN12BufferStreamC2EiiPv+0x54>)
  369444:	2201      	movs	r2, #1
  369446:	54e2      	strb	r2, [r4, r3]
  369448:	1c3a      	adds	r2, r7, #0
  36944a:	4643      	mov	r3, r8
  36944c:	f7ff ff6a 	bl	369324 <_ZN12BufferStream4OpenEiiPv>
  369450:	1c20      	adds	r0, r4, #0
  369452:	bc04      	pop	{r2}
  369454:	4690      	mov	r8, r2
  369456:	bdf0      	pop	{r4, r5, r6, r7, pc}
  369458:	0030a75e 	.word	0x0030a75e
  36945c:	0000123c 	.word	0x0000123c
  369460:	0000040c 	.word	0x0000040c
  369464:	0000041c 	.word	0x0000041c
