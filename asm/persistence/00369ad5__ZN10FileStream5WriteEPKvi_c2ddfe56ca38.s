/* _ZN10FileStream5WriteEPKvi
 * FileStream::Write(void const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71436
 * Address: 0x00369ad5  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: FileStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71436
 * Status: analysis listing
 */

00369ad4 <_ZN10FileStream5WriteEPKvi>:
  369ad4:	b510      	push	{r4, lr}
  369ad6:	1c03      	adds	r3, r0, #0
  369ad8:	20ae      	movs	r0, #174
  369ada:	00c0      	lsls	r0, r0, #3
  369adc:	581c      	ldr	r4, [r3, r0]
  369ade:	2000      	movs	r0, #0
  369ae0:	2c00      	cmp	r4, #0
  369ae2:	d000      	beq.n	369ae6 <_ZN10FileStream5WriteEPKvi+0x12>
  369ae4:	bd10      	pop	{r4, pc}
  369ae6:	1c18      	adds	r0, r3, #0
  369ae8:	3008      	adds	r0, #8
  369aea:	f1a9 f96b 	bl	512dc4 <_ZN3glf10FileStream5WriteEPKvj>
  369aee:	e7f9      	b.n	369ae4 <_ZN10FileStream5WriteEPKvi+0x10>
