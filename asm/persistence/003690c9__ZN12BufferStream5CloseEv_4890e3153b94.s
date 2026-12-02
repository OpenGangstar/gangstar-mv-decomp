/* _ZN12BufferStream5CloseEv
 * BufferStream::Close()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70866
 * Address: 0x003690c9  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70866
 * Status: analysis listing
 */

003690c8 <_ZN12BufferStream5CloseEv>:
  3690c8:	b570      	push	{r4, r5, r6, lr}
  3690ca:	4b0e      	ldr	r3, [pc, #56]	(369104 <_ZN12BufferStream5CloseEv+0x3c>)
  3690cc:	1c04      	adds	r4, r0, #0
  3690ce:	5cc3      	ldrb	r3, [r0, r3]
  3690d0:	2b00      	cmp	r3, #0
  3690d2:	d014      	beq.n	3690fe <_ZN12BufferStream5CloseEv+0x36>
  3690d4:	4e0c      	ldr	r6, [pc, #48]	(369108 <_ZN12BufferStream5CloseEv+0x40>)
  3690d6:	1d65      	adds	r5, r4, #5
  3690d8:	5980      	ldr	r0, [r0, r6]
  3690da:	2800      	cmp	r0, #0
  3690dc:	d005      	beq.n	3690ea <_ZN12BufferStream5CloseEv+0x22>
  3690de:	42a8      	cmp	r0, r5
  3690e0:	d003      	beq.n	3690ea <_ZN12BufferStream5CloseEv+0x22>
  3690e2:	f718 f999 	bl	281418 <_ZdaPv>
  3690e6:	2300      	movs	r3, #0
  3690e8:	51a3      	str	r3, [r4, r6]
  3690ea:	4b07      	ldr	r3, [pc, #28]	(369108 <_ZN12BufferStream5CloseEv+0x40>)
  3690ec:	2200      	movs	r2, #0
  3690ee:	50e5      	str	r5, [r4, r3]
  3690f0:	2382      	movs	r3, #130
  3690f2:	00db      	lsls	r3, r3, #3
  3690f4:	50e2      	str	r2, [r4, r3]
  3690f6:	4a05      	ldr	r2, [pc, #20]	(36910c <_ZN12BufferStream5CloseEv+0x44>)
  3690f8:	2380      	movs	r3, #128
  3690fa:	00db      	lsls	r3, r3, #3
  3690fc:	50a3      	str	r3, [r4, r2]
  3690fe:	2300      	movs	r3, #0
  369100:	7123      	strb	r3, [r4, #4]
  369102:	bd70      	pop	{r4, r5, r6, pc}
  369104:	0000041c 	.word	0x0000041c
  369108:	0000040c 	.word	0x0000040c
  36910c:	00000414 	.word	0x00000414
