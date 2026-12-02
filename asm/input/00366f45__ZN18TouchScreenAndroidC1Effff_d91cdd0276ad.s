/* _ZN18TouchScreenAndroidC1Effff
 * TouchScreenAndroid::TouchScreenAndroid(float, float, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61224
 * Address: 0x00366f45  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenAndroid
 * Source file candidate: TouchScreenAndroid.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61224
 * Status: analysis listing
 */

00366f44 <_ZN18TouchScreenAndroidC1Effff>:
  366f44:	b5f0      	push	{r4, r5, r6, r7, lr}
  366f46:	4647      	mov	r7, r8
  366f48:	b480      	push	{r7}
  366f4a:	4d15      	ldr	r5, [pc, #84]	(366fa0 <_ZN18TouchScreenAndroidC1Effff+0x5c>)
  366f4c:	1c04      	adds	r4, r0, #0
  366f4e:	1c0e      	adds	r6, r1, #0
  366f50:	4690      	mov	r8, r2
  366f52:	1c1f      	adds	r7, r3, #0
  366f54:	f000 f868 	bl	367028 <_ZN15TouchScreenBaseC2Ev>
  366f58:	4b12      	ldr	r3, [pc, #72]	(366fa4 <_ZN18TouchScreenAndroidC1Effff+0x60>)
  366f5a:	447d      	add	r5, pc
  366f5c:	1c30      	adds	r0, r6, #0
  366f5e:	58eb      	ldr	r3, [r5, r3]
  366f60:	3308      	adds	r3, #8
  366f62:	6023      	str	r3, [r4, #0]
  366f64:	f717 ed16 	blx	27e994 <_stack+0x1fe994>
  366f68:	23ec      	movs	r3, #236
  366f6a:	005b      	lsls	r3, r3, #1
  366f6c:	52e0      	strh	r0, [r4, r3]
  366f6e:	1c38      	adds	r0, r7, #0
  366f70:	f717 ed10 	blx	27e994 <_stack+0x1fe994>
  366f74:	23ed      	movs	r3, #237
  366f76:	005b      	lsls	r3, r3, #1
  366f78:	52e0      	strh	r0, [r4, r3]
  366f7a:	4640      	mov	r0, r8
  366f7c:	f717 ed0a 	blx	27e994 <_stack+0x1fe994>
  366f80:	23ee      	movs	r3, #238
  366f82:	005b      	lsls	r3, r3, #1
  366f84:	52e0      	strh	r0, [r4, r3]
  366f86:	9806      	ldr	r0, [sp, #24]
  366f88:	f717 ed04 	blx	27e994 <_stack+0x1fe994>
  366f8c:	23ef      	movs	r3, #239
  366f8e:	005b      	lsls	r3, r3, #1
  366f90:	52e0      	strh	r0, [r4, r3]
  366f92:	4b05      	ldr	r3, [pc, #20]	(366fa8 <_ZN18TouchScreenAndroidC1Effff+0x64>)
  366f94:	1c20      	adds	r0, r4, #0
  366f96:	58eb      	ldr	r3, [r5, r3]
  366f98:	601c      	str	r4, [r3, #0]
  366f9a:	bc04      	pop	{r2}
  366f9c:	4690      	mov	r8, r2
  366f9e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  366fa0:	0030cc2a 	.word	0x0030cc2a
  366fa4:	00002da0 	.word	0x00002da0
  366fa8:	00000554 	.word	0x00000554
