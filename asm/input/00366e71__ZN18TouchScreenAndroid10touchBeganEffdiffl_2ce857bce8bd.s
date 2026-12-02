/* _ZN18TouchScreenAndroid10touchBeganEffdiffl
 * TouchScreenAndroid::touchBegan(float, float, double, int, float, float, long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68020
 * Address: 0x00366e71  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenAndroid
 * Source file candidate: TouchScreenAndroid.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68020
 * Status: analysis listing
 */

00366e70 <_ZN18TouchScreenAndroid10touchBeganEffdiffl>:
  366e70:	b5f0      	push	{r4, r5, r6, r7, lr}
  366e72:	4657      	mov	r7, sl
  366e74:	4646      	mov	r6, r8
  366e76:	b4c0      	push	{r6, r7}
  366e78:	23e8      	movs	r3, #232
  366e7a:	005b      	lsls	r3, r3, #1
  366e7c:	4c16      	ldr	r4, [pc, #88]	(366ed8 <_ZN18TouchScreenAndroid10touchBeganEffdiffl+0x68>)
  366e7e:	5cc3      	ldrb	r3, [r0, r3]
  366e80:	b083      	sub	sp, #12
  366e82:	447c      	add	r4, pc
  366e84:	1c05      	adds	r5, r0, #0
  366e86:	1c0e      	adds	r6, r1, #0
  366e88:	1c17      	adds	r7, r2, #0
  366e8a:	2b00      	cmp	r3, #0
  366e8c:	d104      	bne.n	366e98 <_ZN18TouchScreenAndroid10touchBeganEffdiffl+0x28>
  366e8e:	b003      	add	sp, #12
  366e90:	bc0c      	pop	{r2, r3}
  366e92:	4690      	mov	r8, r2
  366e94:	469a      	mov	sl, r3
  366e96:	bdf0      	pop	{r4, r5, r6, r7, pc}
  366e98:	f7ff ff32 	bl	366d00 <_Z28isAcceptingInteractionEventsv>
  366e9c:	2800      	cmp	r0, #0
  366e9e:	d0f6      	beq.n	366e8e <_ZN18TouchScreenAndroid10touchBeganEffdiffl+0x1e>
  366ea0:	990f      	ldr	r1, [sp, #60]
  366ea2:	1c28      	adds	r0, r5, #0
  366ea4:	f000 fcd0 	bl	367848 <_ZN15TouchScreenBase5getIDEl>
  366ea8:	4b0c      	ldr	r3, [pc, #48]	(366edc <_ZN18TouchScreenAndroid10touchBeganEffdiffl+0x6c>)
  366eaa:	4682      	mov	sl, r0
  366eac:	1c30      	adds	r0, r6, #0
  366eae:	58e3      	ldr	r3, [r4, r3]
  366eb0:	3308      	adds	r3, #8
  366eb2:	9300      	str	r3, [sp, #0]
  366eb4:	f717 ed6e 	blx	27e994 <_stack+0x1fe994>
  366eb8:	466b      	mov	r3, sp
  366eba:	8098      	strh	r0, [r3, #4]
  366ebc:	1c38      	adds	r0, r7, #0
  366ebe:	f717 ed6a 	blx	27e994 <_stack+0x1fe994>
  366ec2:	466b      	mov	r3, sp
  366ec4:	80d8      	strh	r0, [r3, #6]
  366ec6:	4668      	mov	r0, sp
  366ec8:	f000 fdd6 	bl	367a78 <_ZN15TouchScreenBase12ConvertCoordER7Point2DIsE>
  366ecc:	1c28      	adds	r0, r5, #0
  366ece:	4669      	mov	r1, sp
  366ed0:	4652      	mov	r2, sl
  366ed2:	f000 fa13 	bl	3672fc <_ZN15TouchScreenBase10touchBeganERK7Point2DIsEl>
  366ed6:	e7da      	b.n	366e8e <_ZN18TouchScreenAndroid10touchBeganEffdiffl+0x1e>
  366ed8:	0030cd02 	.word	0x0030cd02
  366edc:	00001940 	.word	0x00001940
