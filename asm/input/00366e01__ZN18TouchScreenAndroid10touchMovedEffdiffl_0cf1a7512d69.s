/* _ZN18TouchScreenAndroid10touchMovedEffdiffl
 * TouchScreenAndroid::touchMoved(float, float, double, int, float, float, long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60277
 * Address: 0x00366e01  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenAndroid
 * Source file candidate: TouchScreenAndroid.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60277
 * Status: analysis listing
 */

00366e00 <_ZN18TouchScreenAndroid10touchMovedEffdiffl>:
  366e00:	b5f0      	push	{r4, r5, r6, r7, lr}
  366e02:	4657      	mov	r7, sl
  366e04:	4646      	mov	r6, r8
  366e06:	b4c0      	push	{r6, r7}
  366e08:	23e8      	movs	r3, #232
  366e0a:	005b      	lsls	r3, r3, #1
  366e0c:	4c16      	ldr	r4, [pc, #88]	(366e68 <_ZN18TouchScreenAndroid10touchMovedEffdiffl+0x68>)
  366e0e:	5cc3      	ldrb	r3, [r0, r3]
  366e10:	b083      	sub	sp, #12
  366e12:	447c      	add	r4, pc
  366e14:	1c05      	adds	r5, r0, #0
  366e16:	1c0e      	adds	r6, r1, #0
  366e18:	1c17      	adds	r7, r2, #0
  366e1a:	2b00      	cmp	r3, #0
  366e1c:	d104      	bne.n	366e28 <_ZN18TouchScreenAndroid10touchMovedEffdiffl+0x28>
  366e1e:	b003      	add	sp, #12
  366e20:	bc0c      	pop	{r2, r3}
  366e22:	4690      	mov	r8, r2
  366e24:	469a      	mov	sl, r3
  366e26:	bdf0      	pop	{r4, r5, r6, r7, pc}
  366e28:	f7ff ff6a 	bl	366d00 <_Z28isAcceptingInteractionEventsv>
  366e2c:	2800      	cmp	r0, #0
  366e2e:	d0f6      	beq.n	366e1e <_ZN18TouchScreenAndroid10touchMovedEffdiffl+0x1e>
  366e30:	990f      	ldr	r1, [sp, #60]
  366e32:	1c28      	adds	r0, r5, #0
  366e34:	f000 fd08 	bl	367848 <_ZN15TouchScreenBase5getIDEl>
  366e38:	4b0c      	ldr	r3, [pc, #48]	(366e6c <_ZN18TouchScreenAndroid10touchMovedEffdiffl+0x6c>)
  366e3a:	4682      	mov	sl, r0
  366e3c:	1c30      	adds	r0, r6, #0
  366e3e:	58e3      	ldr	r3, [r4, r3]
  366e40:	3308      	adds	r3, #8
  366e42:	9300      	str	r3, [sp, #0]
  366e44:	f717 eda6 	blx	27e994 <_stack+0x1fe994>
  366e48:	466b      	mov	r3, sp
  366e4a:	8098      	strh	r0, [r3, #4]
  366e4c:	1c38      	adds	r0, r7, #0
  366e4e:	f717 eda2 	blx	27e994 <_stack+0x1fe994>
  366e52:	466b      	mov	r3, sp
  366e54:	80d8      	strh	r0, [r3, #6]
  366e56:	4668      	mov	r0, sp
  366e58:	f000 fe0e 	bl	367a78 <_ZN15TouchScreenBase12ConvertCoordER7Point2DIsE>
  366e5c:	1c28      	adds	r0, r5, #0
  366e5e:	4669      	mov	r1, sp
  366e60:	4652      	mov	r2, sl
  366e62:	f000 fa97 	bl	367394 <_ZN15TouchScreenBase10touchMovedERK7Point2DIsEl>
  366e66:	e7da      	b.n	366e1e <_ZN18TouchScreenAndroid10touchMovedEffdiffl+0x1e>
  366e68:	0030cd72 	.word	0x0030cd72
  366e6c:	00001940 	.word	0x00001940
