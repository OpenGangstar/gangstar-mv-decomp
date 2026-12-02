/* _ZN10DataStream17ReadUnsignedShortEv
 * DataStream::ReadUnsignedShort()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47479
 * Address: 0x00369625  Size: 0x32
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47479
 * Status: analysis listing
 */

00369624 <_ZN10DataStream17ReadUnsignedShortEv>:
  369624:	b530      	push	{r4, r5, lr}
  369626:	b083      	sub	sp, #12
  369628:	466c      	mov	r4, sp
  36962a:	3406      	adds	r4, #6
  36962c:	2300      	movs	r3, #0
  36962e:	8023      	strh	r3, [r4, #0]
  369630:	6803      	ldr	r3, [r0, #0]
  369632:	1c05      	adds	r5, r0, #0
  369634:	1c21      	adds	r1, r4, #0
  369636:	68db      	ldr	r3, [r3, #12]
  369638:	2202      	movs	r2, #2
  36963a:	4798      	blx	r3
  36963c:	7b2b      	ldrb	r3, [r5, #12]
  36963e:	2b00      	cmp	r3, #0
  369640:	d102      	bne.n	369648 <_ZN10DataStream17ReadUnsignedShortEv+0x24>
  369642:	8820      	ldrh	r0, [r4, #0]
  369644:	b003      	add	sp, #12
  369646:	bd30      	pop	{r4, r5, pc}
  369648:	8823      	ldrh	r3, [r4, #0]
  36964a:	0a18      	lsrs	r0, r3, #8
  36964c:	021b      	lsls	r3, r3, #8
  36964e:	4318      	orrs	r0, r3
  369650:	0400      	lsls	r0, r0, #16
  369652:	0c00      	lsrs	r0, r0, #16
  369654:	e7f6      	b.n	369644 <_ZN10DataStream17ReadUnsignedShortEv+0x20>
