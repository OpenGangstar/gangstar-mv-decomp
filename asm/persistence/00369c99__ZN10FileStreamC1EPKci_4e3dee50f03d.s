/* _ZN10FileStreamC1EPKci
 * FileStream::FileStream(char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51684
 * Address: 0x00369c99  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: FileStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51684
 * Status: analysis listing
 */

00369c98 <_ZN10FileStreamC1EPKci>:
  369c98:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  369c9a:	4d0b      	ldr	r5, [pc, #44]	(369cc8 <_ZN10FileStreamC1EPKci+0x30>)
  369c9c:	1c04      	adds	r4, r0, #0
  369c9e:	1c0e      	adds	r6, r1, #0
  369ca0:	1c17      	adds	r7, r2, #0
  369ca2:	f000 f9c1 	bl	36a028 <_ZN6StreamC2Ev>
  369ca6:	4b09      	ldr	r3, [pc, #36]	(369ccc <_ZN10FileStreamC1EPKci+0x34>)
  369ca8:	447d      	add	r5, pc
  369caa:	1c20      	adds	r0, r4, #0
  369cac:	58eb      	ldr	r3, [r5, r3]
  369cae:	3008      	adds	r0, #8
  369cb0:	3308      	adds	r3, #8
  369cb2:	6023      	str	r3, [r4, #0]
  369cb4:	f1a9 faae 	bl	513214 <_ZN3glf10FileStreamC1Ev>
  369cb8:	1c31      	adds	r1, r6, #0
  369cba:	1c3a      	adds	r2, r7, #0
  369cbc:	1c20      	adds	r0, r4, #0
  369cbe:	f7ff ff3d 	bl	369b3c <_ZN10FileStream4OpenEPKci>
  369cc2:	1c20      	adds	r0, r4, #0
  369cc4:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  369cc6:	46c0      	nop			(mov r8, r8)
  369cc8:	00309edc 	.word	0x00309edc
  369ccc:	000030e8 	.word	0x000030e8
