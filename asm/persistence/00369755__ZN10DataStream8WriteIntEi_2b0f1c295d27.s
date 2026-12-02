/* _ZN10DataStream8WriteIntEi
 * DataStream::WriteInt(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51337
 * Address: 0x00369755  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51337
 * Status: analysis listing
 */

00369754 <_ZN10DataStream8WriteIntEi>:
  369754:	b500      	push	{lr}
  369756:	b083      	sub	sp, #12
  369758:	9101      	str	r1, [sp, #4]
  36975a:	7b03      	ldrb	r3, [r0, #12]
  36975c:	2b00      	cmp	r3, #0
  36975e:	d108      	bne.n	369772 <_ZN10DataStream8WriteIntEi+0x1e>
  369760:	9b01      	ldr	r3, [sp, #4]
  369762:	9301      	str	r3, [sp, #4]
  369764:	6803      	ldr	r3, [r0, #0]
  369766:	a901      	add	r1, sp, #4
  369768:	2204      	movs	r2, #4
  36976a:	691b      	ldr	r3, [r3, #16]
  36976c:	4798      	blx	r3
  36976e:	b003      	add	sp, #12
  369770:	bd00      	pop	{pc}
  369772:	1c0a      	adds	r2, r1, #0
  369774:	0e13      	lsrs	r3, r2, #24
  369776:	0609      	lsls	r1, r1, #24
  369778:	430b      	orrs	r3, r1
  36977a:	21ff      	movs	r1, #255
  36977c:	0409      	lsls	r1, r1, #16
  36977e:	4011      	ands	r1, r2
  369780:	1209      	asrs	r1, r1, #8
  369782:	430b      	orrs	r3, r1
  369784:	21ff      	movs	r1, #255
  369786:	0209      	lsls	r1, r1, #8
  369788:	400a      	ands	r2, r1
  36978a:	0212      	lsls	r2, r2, #8
  36978c:	4313      	orrs	r3, r2
  36978e:	e7e8      	b.n	369762 <_ZN10DataStream8WriteIntEi+0xe>
