/* appUpdate
 * appUpdate
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47914
 * Address: 0x00372f01  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_app.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47914
 * Status: analysis listing
 */

00372f00 <appUpdate>:
  372f00:	b570      	push	{r4, r5, r6, lr}
  372f02:	4c18      	ldr	r4, [pc, #96]	(372f64 <appUpdate+0x64>)
  372f04:	4b18      	ldr	r3, [pc, #96]	(372f68 <appUpdate+0x68>)
  372f06:	447c      	add	r4, pc
  372f08:	58e3      	ldr	r3, [r4, r3]
  372f0a:	781d      	ldrb	r5, [r3, #0]
  372f0c:	2d00      	cmp	r5, #0
  372f0e:	d114      	bne.n	372f3a <appUpdate+0x3a>
  372f10:	4b16      	ldr	r3, [pc, #88]	(372f6c <appUpdate+0x6c>)
  372f12:	58e3      	ldr	r3, [r4, r3]
  372f14:	781b      	ldrb	r3, [r3, #0]
  372f16:	2b00      	cmp	r3, #0
  372f18:	d00b      	beq.n	372f32 <appUpdate+0x32>
  372f1a:	4b15      	ldr	r3, [pc, #84]	(372f70 <appUpdate+0x70>)
  372f1c:	58e6      	ldr	r6, [r4, r3]
  372f1e:	7833      	ldrb	r3, [r6, #0]
  372f20:	2b00      	cmp	r3, #0
  372f22:	d112      	bne.n	372f4a <appUpdate+0x4a>
  372f24:	4b13      	ldr	r3, [pc, #76]	(372f74 <appUpdate+0x74>)
  372f26:	2001      	movs	r0, #1
  372f28:	58e3      	ldr	r3, [r4, r3]
  372f2a:	781b      	ldrb	r3, [r3, #0]
  372f2c:	2b00      	cmp	r3, #0
  372f2e:	d108      	bne.n	372f42 <appUpdate+0x42>
  372f30:	bd70      	pop	{r4, r5, r6, pc}
  372f32:	f1a2 f881 	bl	515038 <_Z13AndroidUpdatev>
  372f36:	2001      	movs	r0, #1
  372f38:	e7fa      	b.n	372f30 <appUpdate+0x30>
  372f3a:	f000 fc79 	bl	373830 <nativeExit>
  372f3e:	2000      	movs	r0, #0
  372f40:	e7f6      	b.n	372f30 <appUpdate+0x30>
  372f42:	f727 fa8f 	bl	29a464 <_Z9IGPupdatev>
  372f46:	2001      	movs	r0, #1
  372f48:	e7f2      	b.n	372f30 <appUpdate+0x30>
  372f4a:	480b      	ldr	r0, [pc, #44]	(372f78 <appUpdate+0x78>)
  372f4c:	1820      	adds	r0, r4, r0
  372f4e:	f001 f9bd 	bl	3742cc <nativeLoadMovie>
  372f52:	4b08      	ldr	r3, [pc, #32]	(372f74 <appUpdate+0x74>)
  372f54:	7035      	strb	r5, [r6, #0]
  372f56:	2001      	movs	r0, #1
  372f58:	58e3      	ldr	r3, [r4, r3]
  372f5a:	781b      	ldrb	r3, [r3, #0]
  372f5c:	2b00      	cmp	r3, #0
  372f5e:	d0e7      	beq.n	372f30 <appUpdate+0x30>
  372f60:	e7ef      	b.n	372f42 <appUpdate+0x42>
  372f62:	46c0      	nop			(mov r8, r8)
  372f64:	00300c7e 	.word	0x00300c7e
  372f68:	000019e4 	.word	0x000019e4
  372f6c:	00002df0 	.word	0x00002df0
  372f70:	00002e48 	.word	0x00002e48
  372f74:	000021fc 	.word	0x000021fc
  372f78:	fff52010 	.word	0xfff52010
