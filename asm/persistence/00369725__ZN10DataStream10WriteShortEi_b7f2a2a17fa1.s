/* _ZN10DataStream10WriteShortEi
 * DataStream::WriteShort(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63429
 * Address: 0x00369725  Size: 0x2e
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63429
 * Status: analysis listing
 */

00369724 <_ZN10DataStream10WriteShortEi>:
  369724:	b500      	push	{lr}
  369726:	7b03      	ldrb	r3, [r0, #12]
  369728:	b083      	sub	sp, #12
  36972a:	2b00      	cmp	r3, #0
  36972c:	d10a      	bne.n	369744 <_ZN10DataStream10WriteShortEi+0x20>
  36972e:	040b      	lsls	r3, r1, #16
  369730:	0c1b      	lsrs	r3, r3, #16
  369732:	4669      	mov	r1, sp
  369734:	3106      	adds	r1, #6
  369736:	800b      	strh	r3, [r1, #0]
  369738:	6803      	ldr	r3, [r0, #0]
  36973a:	2202      	movs	r2, #2
  36973c:	691b      	ldr	r3, [r3, #16]
  36973e:	4798      	blx	r3
  369740:	b003      	add	sp, #12
  369742:	bd00      	pop	{pc}
  369744:	0409      	lsls	r1, r1, #16
  369746:	0e0b      	lsrs	r3, r1, #24
  369748:	0a09      	lsrs	r1, r1, #8
  36974a:	430b      	orrs	r3, r1
  36974c:	041b      	lsls	r3, r3, #16
  36974e:	0c1b      	lsrs	r3, r3, #16
  369750:	e7ef      	b.n	369732 <_ZN10DataStream10WriteShortEi+0xe>
