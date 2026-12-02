/* _ZN10DataStream9ReadFloatEv
 * DataStream::ReadFloat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68585
 * Address: 0x003696a5  Size: 0x3a
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68585
 * Status: analysis listing
 */

003696a4 <_ZN10DataStream9ReadFloatEv>:
  3696a4:	b510      	push	{r4, lr}
  3696a6:	6803      	ldr	r3, [r0, #0]
  3696a8:	b082      	sub	sp, #8
  3696aa:	1c04      	adds	r4, r0, #0
  3696ac:	68db      	ldr	r3, [r3, #12]
  3696ae:	a901      	add	r1, sp, #4
  3696b0:	2204      	movs	r2, #4
  3696b2:	4798      	blx	r3
  3696b4:	7b23      	ldrb	r3, [r4, #12]
  3696b6:	2b00      	cmp	r3, #0
  3696b8:	d102      	bne.n	3696c0 <_ZN10DataStream9ReadFloatEv+0x1c>
  3696ba:	9801      	ldr	r0, [sp, #4]
  3696bc:	b002      	add	sp, #8
  3696be:	bd10      	pop	{r4, pc}
  3696c0:	9b01      	ldr	r3, [sp, #4]
  3696c2:	0e1a      	lsrs	r2, r3, #24
  3696c4:	0618      	lsls	r0, r3, #24
  3696c6:	4310      	orrs	r0, r2
  3696c8:	22ff      	movs	r2, #255
  3696ca:	0412      	lsls	r2, r2, #16
  3696cc:	401a      	ands	r2, r3
  3696ce:	1212      	asrs	r2, r2, #8
  3696d0:	4310      	orrs	r0, r2
  3696d2:	22ff      	movs	r2, #255
  3696d4:	0212      	lsls	r2, r2, #8
  3696d6:	4013      	ands	r3, r2
  3696d8:	021b      	lsls	r3, r3, #8
  3696da:	4318      	orrs	r0, r3
  3696dc:	e7ee      	b.n	3696bc <_ZN10DataStream9ReadFloatEv+0x18>
