/* _ZN10FileStream5CloseEv
 * FileStream::Close()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54489
 * Address: 0x00369b11  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: FileStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54489
 * Status: analysis listing
 */

00369b10 <_ZN10FileStream5CloseEv>:
  369b10:	b570      	push	{r4, r5, r6, lr}
  369b12:	7903      	ldrb	r3, [r0, #4]
  369b14:	1c04      	adds	r4, r0, #0
  369b16:	2b00      	cmp	r3, #0
  369b18:	d008      	beq.n	369b2c <_ZN10FileStream5CloseEv+0x1c>
  369b1a:	25ae      	movs	r5, #174
  369b1c:	00ed      	lsls	r5, r5, #3
  369b1e:	5940      	ldr	r0, [r0, r5]
  369b20:	2800      	cmp	r0, #0
  369b22:	d003      	beq.n	369b2c <_ZN10FileStream5CloseEv+0x1c>
  369b24:	f718 fae2 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  369b28:	2300      	movs	r3, #0
  369b2a:	5163      	str	r3, [r4, r5]
  369b2c:	1c20      	adds	r0, r4, #0
  369b2e:	3008      	adds	r0, #8
  369b30:	f1a9 fc6e 	bl	513410 <_ZN3glf10FileStream5CloseEv>
  369b34:	2300      	movs	r3, #0
  369b36:	7123      	strb	r3, [r4, #4]
  369b38:	bd70      	pop	{r4, r5, r6, pc}
