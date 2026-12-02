/* _ZN10FileStreamD2Ev
 * FileStream::~FileStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46641
 * Address: 0x00369c65  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: FileStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46641
 * Status: analysis listing
 */

00369c64 <_ZN10FileStreamD2Ev>:
  369c64:	b570      	push	{r4, r5, r6, lr}
  369c66:	4d09      	ldr	r5, [pc, #36]	(369c8c <_ZN10FileStreamD2Ev+0x28>)
  369c68:	4b09      	ldr	r3, [pc, #36]	(369c90 <_ZN10FileStreamD2Ev+0x2c>)
  369c6a:	1c04      	adds	r4, r0, #0
  369c6c:	447d      	add	r5, pc
  369c6e:	58eb      	ldr	r3, [r5, r3]
  369c70:	3308      	adds	r3, #8
  369c72:	6003      	str	r3, [r0, #0]
  369c74:	f7ff ff4c 	bl	369b10 <_ZN10FileStream5CloseEv>
  369c78:	1c20      	adds	r0, r4, #0
  369c7a:	3008      	adds	r0, #8
  369c7c:	f1a9 fbd6 	bl	51342c <_ZN3glf10FileStreamD1Ev>
  369c80:	4b04      	ldr	r3, [pc, #16]	(369c94 <_ZN10FileStreamD2Ev+0x30>)
  369c82:	1c20      	adds	r0, r4, #0
  369c84:	58eb      	ldr	r3, [r5, r3]
  369c86:	3308      	adds	r3, #8
  369c88:	6023      	str	r3, [r4, #0]
  369c8a:	bd70      	pop	{r4, r5, r6, pc}
  369c8c:	00309f18 	.word	0x00309f18
  369c90:	000030e8 	.word	0x000030e8
  369c94:	00002348 	.word	0x00002348
