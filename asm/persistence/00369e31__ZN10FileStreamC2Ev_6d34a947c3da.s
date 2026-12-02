/* _ZN10FileStreamC2Ev
 * FileStream::FileStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55250
 * Address: 0x00369e31  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: FileStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55250
 * Status: analysis listing
 */

00369e30 <_ZN10FileStreamC2Ev>:
  369e30:	b570      	push	{r4, r5, r6, lr}
  369e32:	4d07      	ldr	r5, [pc, #28]	(369e50 <_ZN10FileStreamC2Ev+0x20>)
  369e34:	1c04      	adds	r4, r0, #0
  369e36:	f000 f8f7 	bl	36a028 <_ZN6StreamC2Ev>
  369e3a:	4b06      	ldr	r3, [pc, #24]	(369e54 <_ZN10FileStreamC2Ev+0x24>)
  369e3c:	447d      	add	r5, pc
  369e3e:	1c20      	adds	r0, r4, #0
  369e40:	58eb      	ldr	r3, [r5, r3]
  369e42:	3008      	adds	r0, #8
  369e44:	3308      	adds	r3, #8
  369e46:	6023      	str	r3, [r4, #0]
  369e48:	f1a9 f9e4 	bl	513214 <_ZN3glf10FileStreamC1Ev>
  369e4c:	1c20      	adds	r0, r4, #0
  369e4e:	bd70      	pop	{r4, r5, r6, pc}
  369e50:	00309d48 	.word	0x00309d48
  369e54:	000030e8 	.word	0x000030e8
