/* _ZN10FileStreamD1Ev
 * FileStream::~FileStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68530
 * Address: 0x00369c1d  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: FileStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68530
 * Status: analysis listing
 */

00369c1c <_ZN10FileStreamD1Ev>:
  369c1c:	b570      	push	{r4, r5, r6, lr}
  369c1e:	4d09      	ldr	r5, [pc, #36]	(369c44 <_ZN10FileStreamD1Ev+0x28>)
  369c20:	4b09      	ldr	r3, [pc, #36]	(369c48 <_ZN10FileStreamD1Ev+0x2c>)
  369c22:	1c04      	adds	r4, r0, #0
  369c24:	447d      	add	r5, pc
  369c26:	58eb      	ldr	r3, [r5, r3]
  369c28:	3308      	adds	r3, #8
  369c2a:	6003      	str	r3, [r0, #0]
  369c2c:	f7ff ff70 	bl	369b10 <_ZN10FileStream5CloseEv>
  369c30:	1c20      	adds	r0, r4, #0
  369c32:	3008      	adds	r0, #8
  369c34:	f1a9 fbfa 	bl	51342c <_ZN3glf10FileStreamD1Ev>
  369c38:	4b04      	ldr	r3, [pc, #16]	(369c4c <_ZN10FileStreamD1Ev+0x30>)
  369c3a:	1c20      	adds	r0, r4, #0
  369c3c:	58eb      	ldr	r3, [r5, r3]
  369c3e:	3308      	adds	r3, #8
  369c40:	6023      	str	r3, [r4, #0]
  369c42:	bd70      	pop	{r4, r5, r6, pc}
  369c44:	00309f60 	.word	0x00309f60
  369c48:	000030e8 	.word	0x000030e8
  369c4c:	00002348 	.word	0x00002348
