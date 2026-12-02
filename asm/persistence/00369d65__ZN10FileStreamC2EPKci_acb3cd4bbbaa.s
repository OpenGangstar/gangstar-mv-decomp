/* _ZN10FileStreamC2EPKci
 * FileStream::FileStream(char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59316
 * Address: 0x00369d65  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: FileStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59316
 * Status: analysis listing
 */

00369d64 <_ZN10FileStreamC2EPKci>:
  369d64:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  369d66:	4d0b      	ldr	r5, [pc, #44]	(369d94 <_ZN10FileStreamC2EPKci+0x30>)
  369d68:	1c04      	adds	r4, r0, #0
  369d6a:	1c0e      	adds	r6, r1, #0
  369d6c:	1c17      	adds	r7, r2, #0
  369d6e:	f000 f95b 	bl	36a028 <_ZN6StreamC2Ev>
  369d72:	4b09      	ldr	r3, [pc, #36]	(369d98 <_ZN10FileStreamC2EPKci+0x34>)
  369d74:	447d      	add	r5, pc
  369d76:	1c20      	adds	r0, r4, #0
  369d78:	58eb      	ldr	r3, [r5, r3]
  369d7a:	3008      	adds	r0, #8
  369d7c:	3308      	adds	r3, #8
  369d7e:	6023      	str	r3, [r4, #0]
  369d80:	f1a9 fa48 	bl	513214 <_ZN3glf10FileStreamC1Ev>
  369d84:	1c31      	adds	r1, r6, #0
  369d86:	1c3a      	adds	r2, r7, #0
  369d88:	1c20      	adds	r0, r4, #0
  369d8a:	f7ff fed7 	bl	369b3c <_ZN10FileStream4OpenEPKci>
  369d8e:	1c20      	adds	r0, r4, #0
  369d90:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  369d92:	46c0      	nop			(mov r8, r8)
  369d94:	00309e10 	.word	0x00309e10
  369d98:	000030e8 	.word	0x000030e8
