/* _ZN10DataStream5Peek4Ev
 * DataStream::Peek4()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58198
 * Address: 0x00369819  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58198
 * Status: analysis listing
 */

00369818 <_ZN10DataStream5Peek4Ev>:
  369818:	b510      	push	{r4, lr}
  36981a:	1c04      	adds	r4, r0, #0
  36981c:	6880      	ldr	r0, [r0, #8]
  36981e:	b082      	sub	sp, #8
  369820:	a901      	add	r1, sp, #4
  369822:	6803      	ldr	r3, [r0, #0]
  369824:	2204      	movs	r2, #4
  369826:	6a1b      	ldr	r3, [r3, #32]
  369828:	4798      	blx	r3
  36982a:	7b23      	ldrb	r3, [r4, #12]
  36982c:	2b00      	cmp	r3, #0
  36982e:	d102      	bne.n	369836 <_ZN10DataStream5Peek4Ev+0x1e>
  369830:	9801      	ldr	r0, [sp, #4]
  369832:	b002      	add	sp, #8
  369834:	bd10      	pop	{r4, pc}
  369836:	9b01      	ldr	r3, [sp, #4]
  369838:	0e1a      	lsrs	r2, r3, #24
  36983a:	0618      	lsls	r0, r3, #24
  36983c:	4310      	orrs	r0, r2
  36983e:	22ff      	movs	r2, #255
  369840:	0412      	lsls	r2, r2, #16
  369842:	401a      	ands	r2, r3
  369844:	1212      	asrs	r2, r2, #8
  369846:	4310      	orrs	r0, r2
  369848:	22ff      	movs	r2, #255
  36984a:	0212      	lsls	r2, r2, #8
  36984c:	4013      	ands	r3, r2
  36984e:	021b      	lsls	r3, r3, #8
  369850:	4318      	orrs	r0, r3
  369852:	e7ee      	b.n	369832 <_ZN10DataStream5Peek4Ev+0x1a>
