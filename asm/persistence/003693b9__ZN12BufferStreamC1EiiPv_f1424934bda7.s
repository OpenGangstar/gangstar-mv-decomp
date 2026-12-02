/* _ZN12BufferStreamC1EiiPv
 * BufferStream::BufferStream(int, int, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67850
 * Address: 0x003693b9  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67850
 * Status: analysis listing
 */

003693b8 <_ZN12BufferStreamC1EiiPv>:
  3693b8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3693ba:	4647      	mov	r7, r8
  3693bc:	b480      	push	{r7}
  3693be:	4d10      	ldr	r5, [pc, #64]	(369400 <_ZN12BufferStreamC1EiiPv+0x48>)
  3693c0:	1c04      	adds	r4, r0, #0
  3693c2:	1c17      	adds	r7, r2, #0
  3693c4:	4698      	mov	r8, r3
  3693c6:	1c0e      	adds	r6, r1, #0
  3693c8:	f000 fe2e 	bl	36a028 <_ZN6StreamC2Ev>
  3693cc:	4b0d      	ldr	r3, [pc, #52]	(369404 <_ZN12BufferStreamC1EiiPv+0x4c>)
  3693ce:	447d      	add	r5, pc
  3693d0:	2200      	movs	r2, #0
  3693d2:	58eb      	ldr	r3, [r5, r3]
  3693d4:	1c20      	adds	r0, r4, #0
  3693d6:	1c31      	adds	r1, r6, #0
  3693d8:	3308      	adds	r3, #8
  3693da:	6023      	str	r3, [r4, #0]
  3693dc:	4b0a      	ldr	r3, [pc, #40]	(369408 <_ZN12BufferStreamC1EiiPv+0x50>)
  3693de:	50e2      	str	r2, [r4, r3]
  3693e0:	3308      	adds	r3, #8
  3693e2:	50e2      	str	r2, [r4, r3]
  3693e4:	2383      	movs	r3, #131
  3693e6:	00db      	lsls	r3, r3, #3
  3693e8:	50e2      	str	r2, [r4, r3]
  3693ea:	4b08      	ldr	r3, [pc, #32]	(36940c <_ZN12BufferStreamC1EiiPv+0x54>)
  3693ec:	2201      	movs	r2, #1
  3693ee:	54e2      	strb	r2, [r4, r3]
  3693f0:	1c3a      	adds	r2, r7, #0
  3693f2:	4643      	mov	r3, r8
  3693f4:	f7ff ff96 	bl	369324 <_ZN12BufferStream4OpenEiiPv>
  3693f8:	1c20      	adds	r0, r4, #0
  3693fa:	bc04      	pop	{r2}
  3693fc:	4690      	mov	r8, r2
  3693fe:	bdf0      	pop	{r4, r5, r6, r7, pc}
  369400:	0030a7b6 	.word	0x0030a7b6
  369404:	0000123c 	.word	0x0000123c
  369408:	0000040c 	.word	0x0000040c
  36940c:	0000041c 	.word	0x0000041c
