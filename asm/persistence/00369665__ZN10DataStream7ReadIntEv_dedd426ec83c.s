/* _ZN10DataStream7ReadIntEv
 * DataStream::ReadInt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60585
 * Address: 0x00369665  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60585
 * Status: analysis listing
 */

00369664 <_ZN10DataStream7ReadIntEv>:
  369664:	b510      	push	{r4, lr}
  369666:	b082      	sub	sp, #8
  369668:	2300      	movs	r3, #0
  36966a:	9301      	str	r3, [sp, #4]
  36966c:	6803      	ldr	r3, [r0, #0]
  36966e:	1c04      	adds	r4, r0, #0
  369670:	a901      	add	r1, sp, #4
  369672:	68db      	ldr	r3, [r3, #12]
  369674:	2204      	movs	r2, #4
  369676:	4798      	blx	r3
  369678:	7b23      	ldrb	r3, [r4, #12]
  36967a:	2b00      	cmp	r3, #0
  36967c:	d102      	bne.n	369684 <_ZN10DataStream7ReadIntEv+0x20>
  36967e:	9801      	ldr	r0, [sp, #4]
  369680:	b002      	add	sp, #8
  369682:	bd10      	pop	{r4, pc}
  369684:	9b01      	ldr	r3, [sp, #4]
  369686:	0e1a      	lsrs	r2, r3, #24
  369688:	0618      	lsls	r0, r3, #24
  36968a:	4310      	orrs	r0, r2
  36968c:	22ff      	movs	r2, #255
  36968e:	0412      	lsls	r2, r2, #16
  369690:	401a      	ands	r2, r3
  369692:	1212      	asrs	r2, r2, #8
  369694:	4310      	orrs	r0, r2
  369696:	22ff      	movs	r2, #255
  369698:	0212      	lsls	r2, r2, #8
  36969a:	4013      	ands	r3, r2
  36969c:	021b      	lsls	r3, r3, #8
  36969e:	4318      	orrs	r0, r3
  3696a0:	e7ee      	b.n	369680 <_ZN10DataStream7ReadIntEv+0x1c>
