/* _ZN10FileStream4OpenEPKci
 * FileStream::Open(char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66126
 * Address: 0x00369b3d  Size: 0xc0
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: FileStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66126
 * Status: analysis listing
 */

00369b3c <_ZN10FileStream4OpenEPKci>:
  369b3c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  369b3e:	4c2a      	ldr	r4, [pc, #168]	(369be8 <_ZN10FileStream4OpenEPKci+0xac>)
  369b40:	2701      	movs	r7, #1
  369b42:	1c05      	adds	r5, r0, #0
  369b44:	447c      	add	r4, pc
  369b46:	1c0e      	adds	r6, r1, #0
  369b48:	4017      	ands	r7, r2
  369b4a:	0793      	lsls	r3, r2, #30
  369b4c:	d448      	bmi.n	369be0 <_ZN10FileStream4OpenEPKci+0xa4>
  369b4e:	0713      	lsls	r3, r2, #28
  369b50:	d443      	bmi.n	369bda <_ZN10FileStream4OpenEPKci+0x9e>
  369b52:	06d3      	lsls	r3, r2, #27
  369b54:	d43e      	bmi.n	369bd4 <_ZN10FileStream4OpenEPKci+0x98>
  369b56:	0693      	lsls	r3, r2, #26
  369b58:	d43a      	bmi.n	369bd0 <_ZN10FileStream4OpenEPKci+0x94>
  369b5a:	0613      	lsls	r3, r2, #24
  369b5c:	d434      	bmi.n	369bc8 <_ZN10FileStream4OpenEPKci+0x8c>
  369b5e:	2380      	movs	r3, #128
  369b60:	011b      	lsls	r3, r3, #4
  369b62:	431f      	orrs	r7, r3
  369b64:	4921      	ldr	r1, [pc, #132]	(369bec <_ZN10FileStream4OpenEPKci+0xb0>)
  369b66:	1c30      	adds	r0, r6, #0
  369b68:	1861      	adds	r1, r4, r1
  369b6a:	f715 ea50 	blx	27f00c <_stack+0x1ff00c>
  369b6e:	2800      	cmp	r0, #0
  369b70:	d00f      	beq.n	369b92 <_ZN10FileStream4OpenEPKci+0x56>
  369b72:	1c2c      	adds	r4, r5, #0
  369b74:	3408      	adds	r4, #8
  369b76:	1c3a      	adds	r2, r7, #0
  369b78:	1c31      	adds	r1, r6, #0
  369b7a:	1c20      	adds	r0, r4, #0
  369b7c:	f1a9 f98a 	bl	512e94 <_ZN3glf10FileStream4OpenEPKcNS_3ios8openflagE>
  369b80:	1c20      	adds	r0, r4, #0
  369b82:	f1ab f96d 	bl	514e60 <_ZNK3glf6Stream8IsOpenedEv>
  369b86:	23ae      	movs	r3, #174
  369b88:	00db      	lsls	r3, r3, #3
  369b8a:	2200      	movs	r2, #0
  369b8c:	7128      	strb	r0, [r5, #4]
  369b8e:	50ea      	str	r2, [r5, r3]
  369b90:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  369b92:	4917      	ldr	r1, [pc, #92]	(369bf0 <_ZN10FileStream4OpenEPKci+0xb4>)
  369b94:	1c30      	adds	r0, r6, #0
  369b96:	1861      	adds	r1, r4, r1
  369b98:	f715 ea38 	blx	27f00c <_stack+0x1ff00c>
  369b9c:	2800      	cmp	r0, #0
  369b9e:	d1e8      	bne.n	369b72 <_ZN10FileStream4OpenEPKci+0x36>
  369ba0:	4914      	ldr	r1, [pc, #80]	(369bf4 <_ZN10FileStream4OpenEPKci+0xb8>)
  369ba2:	225e      	movs	r2, #94
  369ba4:	2301      	movs	r3, #1
  369ba6:	1861      	adds	r1, r4, r1
  369ba8:	202c      	movs	r0, #44
  369baa:	f717 fcb9 	bl	281520 <_Z11CustomAllocjPKcii>
  369bae:	1c31      	adds	r1, r6, #0
  369bb0:	1c04      	adds	r4, r0, #0
  369bb2:	f097 f8ad 	bl	400d10 <_ZN6glitch2io12CGlfReadFileC1EPKc>
  369bb6:	23ae      	movs	r3, #174
  369bb8:	00db      	lsls	r3, r3, #3
  369bba:	50ec      	str	r4, [r5, r3]
  369bbc:	6823      	ldr	r3, [r4, #0]
  369bbe:	1c20      	adds	r0, r4, #0
  369bc0:	6bdb      	ldr	r3, [r3, #60]
  369bc2:	4798      	blx	r3
  369bc4:	7128      	strb	r0, [r5, #4]
  369bc6:	e7e3      	b.n	369b90 <_ZN10FileStream4OpenEPKci+0x54>
  369bc8:	2380      	movs	r3, #128
  369bca:	00db      	lsls	r3, r3, #3
  369bcc:	431f      	orrs	r7, r3
  369bce:	e7c9      	b.n	369b64 <_ZN10FileStream4OpenEPKci+0x28>
  369bd0:	2712      	movs	r7, #18
  369bd2:	e7c2      	b.n	369b5a <_ZN10FileStream4OpenEPKci+0x1e>
  369bd4:	2308      	movs	r3, #8
  369bd6:	431f      	orrs	r7, r3
  369bd8:	e7bd      	b.n	369b56 <_ZN10FileStream4OpenEPKci+0x1a>
  369bda:	2304      	movs	r3, #4
  369bdc:	431f      	orrs	r7, r3
  369bde:	e7b8      	b.n	369b52 <_ZN10FileStream4OpenEPKci+0x16>
  369be0:	4b05      	ldr	r3, [pc, #20]	(369bf8 <_ZN10FileStream4OpenEPKci+0xbc>)
  369be2:	431f      	orrs	r7, r3
  369be4:	e7b3      	b.n	369b4e <_ZN10FileStream4OpenEPKci+0x12>
  369be6:	46c0      	nop			(mov r8, r8)
  369be8:	0030a040 	.word	0x0030a040
  369bec:	fff51460 	.word	0xfff51460
  369bf0:	fff51468 	.word	0xfff51468
  369bf4:	fff51478 	.word	0xfff51478
  369bf8:	00000402 	.word	0x00000402
