/* _ZN10DataStream10WriteFloatEf
 * DataStream::WriteFloat(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48353
 * Address: 0x00369791  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48353
 * Status: analysis listing
 */

00369790 <_ZN10DataStream10WriteFloatEf>:
  369790:	b500      	push	{lr}
  369792:	b083      	sub	sp, #12
  369794:	9101      	str	r1, [sp, #4]
  369796:	7b03      	ldrb	r3, [r0, #12]
  369798:	2b00      	cmp	r3, #0
  36979a:	d108      	bne.n	3697ae <_ZN10DataStream10WriteFloatEf+0x1e>
  36979c:	9b01      	ldr	r3, [sp, #4]
  36979e:	9301      	str	r3, [sp, #4]
  3697a0:	6803      	ldr	r3, [r0, #0]
  3697a2:	a901      	add	r1, sp, #4
  3697a4:	2204      	movs	r2, #4
  3697a6:	691b      	ldr	r3, [r3, #16]
  3697a8:	4798      	blx	r3
  3697aa:	b003      	add	sp, #12
  3697ac:	bd00      	pop	{pc}
  3697ae:	9a01      	ldr	r2, [sp, #4]
  3697b0:	0611      	lsls	r1, r2, #24
  3697b2:	0e13      	lsrs	r3, r2, #24
  3697b4:	430b      	orrs	r3, r1
  3697b6:	21ff      	movs	r1, #255
  3697b8:	0409      	lsls	r1, r1, #16
  3697ba:	4011      	ands	r1, r2
  3697bc:	1209      	asrs	r1, r1, #8
  3697be:	430b      	orrs	r3, r1
  3697c0:	21ff      	movs	r1, #255
  3697c2:	0209      	lsls	r1, r1, #8
  3697c4:	400a      	ands	r2, r1
  3697c6:	0212      	lsls	r2, r2, #8
  3697c8:	4313      	orrs	r3, r2
  3697ca:	e7e8      	b.n	36979e <_ZN10DataStream10WriteFloatEf+0xe>
