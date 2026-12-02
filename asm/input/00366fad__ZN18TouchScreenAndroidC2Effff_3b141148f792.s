/* _ZN18TouchScreenAndroidC2Effff
 * TouchScreenAndroid::TouchScreenAndroid(float, float, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67700
 * Address: 0x00366fad  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenAndroid
 * Source file candidate: TouchScreenAndroid.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67700
 * Status: analysis listing
 */

00366fac <_ZN18TouchScreenAndroidC2Effff>:
  366fac:	b5f0      	push	{r4, r5, r6, r7, lr}
  366fae:	4647      	mov	r7, r8
  366fb0:	b480      	push	{r7}
  366fb2:	4d15      	ldr	r5, [pc, #84]	(367008 <_ZN18TouchScreenAndroidC2Effff+0x5c>)
  366fb4:	1c04      	adds	r4, r0, #0
  366fb6:	1c0e      	adds	r6, r1, #0
  366fb8:	4690      	mov	r8, r2
  366fba:	1c1f      	adds	r7, r3, #0
  366fbc:	f000 f834 	bl	367028 <_ZN15TouchScreenBaseC2Ev>
  366fc0:	4b12      	ldr	r3, [pc, #72]	(36700c <_ZN18TouchScreenAndroidC2Effff+0x60>)
  366fc2:	447d      	add	r5, pc
  366fc4:	1c30      	adds	r0, r6, #0
  366fc6:	58eb      	ldr	r3, [r5, r3]
  366fc8:	3308      	adds	r3, #8
  366fca:	6023      	str	r3, [r4, #0]
  366fcc:	f717 ece2 	blx	27e994 <_stack+0x1fe994>
  366fd0:	23ec      	movs	r3, #236
  366fd2:	005b      	lsls	r3, r3, #1
  366fd4:	52e0      	strh	r0, [r4, r3]
  366fd6:	1c38      	adds	r0, r7, #0
  366fd8:	f717 ecdc 	blx	27e994 <_stack+0x1fe994>
  366fdc:	23ed      	movs	r3, #237
  366fde:	005b      	lsls	r3, r3, #1
  366fe0:	52e0      	strh	r0, [r4, r3]
  366fe2:	4640      	mov	r0, r8
  366fe4:	f717 ecd6 	blx	27e994 <_stack+0x1fe994>
  366fe8:	23ee      	movs	r3, #238
  366fea:	005b      	lsls	r3, r3, #1
  366fec:	52e0      	strh	r0, [r4, r3]
  366fee:	9806      	ldr	r0, [sp, #24]
  366ff0:	f717 ecd0 	blx	27e994 <_stack+0x1fe994>
  366ff4:	23ef      	movs	r3, #239
  366ff6:	005b      	lsls	r3, r3, #1
  366ff8:	52e0      	strh	r0, [r4, r3]
  366ffa:	4b05      	ldr	r3, [pc, #20]	(367010 <_ZN18TouchScreenAndroidC2Effff+0x64>)
  366ffc:	1c20      	adds	r0, r4, #0
  366ffe:	58eb      	ldr	r3, [r5, r3]
  367000:	601c      	str	r4, [r3, #0]
  367002:	bc04      	pop	{r2}
  367004:	4690      	mov	r8, r2
  367006:	bdf0      	pop	{r4, r5, r6, r7, pc}
  367008:	0030cbc2 	.word	0x0030cbc2
  36700c:	00002da0 	.word	0x00002da0
  367010:	00000554 	.word	0x00000554
