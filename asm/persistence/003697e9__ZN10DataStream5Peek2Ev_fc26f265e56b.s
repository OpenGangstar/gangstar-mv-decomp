/* _ZN10DataStream5Peek2Ev
 * DataStream::Peek2()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54444
 * Address: 0x003697e9  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54444
 * Status: analysis listing
 */

003697e8 <_ZN10DataStream5Peek2Ev>:
  3697e8:	b530      	push	{r4, r5, lr}
  3697ea:	1c05      	adds	r5, r0, #0
  3697ec:	6880      	ldr	r0, [r0, #8]
  3697ee:	b083      	sub	sp, #12
  3697f0:	466c      	mov	r4, sp
  3697f2:	6803      	ldr	r3, [r0, #0]
  3697f4:	3406      	adds	r4, #6
  3697f6:	1c21      	adds	r1, r4, #0
  3697f8:	6a1b      	ldr	r3, [r3, #32]
  3697fa:	2202      	movs	r2, #2
  3697fc:	4798      	blx	r3
  3697fe:	7b2b      	ldrb	r3, [r5, #12]
  369800:	2b00      	cmp	r3, #0
  369802:	d102      	bne.n	36980a <_ZN10DataStream5Peek2Ev+0x22>
  369804:	8820      	ldrh	r0, [r4, #0]
  369806:	b003      	add	sp, #12
  369808:	bd30      	pop	{r4, r5, pc}
  36980a:	8823      	ldrh	r3, [r4, #0]
  36980c:	0a18      	lsrs	r0, r3, #8
  36980e:	021b      	lsls	r3, r3, #8
  369810:	4318      	orrs	r0, r3
  369812:	0400      	lsls	r0, r0, #16
  369814:	0c00      	lsrs	r0, r0, #16
  369816:	e7f6      	b.n	369806 <_ZN10DataStream5Peek2Ev+0x1e>
