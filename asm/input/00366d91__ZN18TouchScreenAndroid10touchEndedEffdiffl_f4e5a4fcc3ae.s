/* _ZN18TouchScreenAndroid10touchEndedEffdiffl
 * TouchScreenAndroid::touchEnded(float, float, double, int, float, float, long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48585
 * Address: 0x00366d91  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenAndroid
 * Source file candidate: TouchScreenAndroid.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48585
 * Status: analysis listing
 */

00366d90 <_ZN18TouchScreenAndroid10touchEndedEffdiffl>:
  366d90:	b5f0      	push	{r4, r5, r6, r7, lr}
  366d92:	4657      	mov	r7, sl
  366d94:	4646      	mov	r6, r8
  366d96:	b4c0      	push	{r6, r7}
  366d98:	23e8      	movs	r3, #232
  366d9a:	005b      	lsls	r3, r3, #1
  366d9c:	4c16      	ldr	r4, [pc, #88]	(366df8 <_ZN18TouchScreenAndroid10touchEndedEffdiffl+0x68>)
  366d9e:	5cc3      	ldrb	r3, [r0, r3]
  366da0:	b083      	sub	sp, #12
  366da2:	447c      	add	r4, pc
  366da4:	1c05      	adds	r5, r0, #0
  366da6:	1c0e      	adds	r6, r1, #0
  366da8:	1c17      	adds	r7, r2, #0
  366daa:	2b00      	cmp	r3, #0
  366dac:	d104      	bne.n	366db8 <_ZN18TouchScreenAndroid10touchEndedEffdiffl+0x28>
  366dae:	b003      	add	sp, #12
  366db0:	bc0c      	pop	{r2, r3}
  366db2:	4690      	mov	r8, r2
  366db4:	469a      	mov	sl, r3
  366db6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  366db8:	f7ff ffa2 	bl	366d00 <_Z28isAcceptingInteractionEventsv>
  366dbc:	2800      	cmp	r0, #0
  366dbe:	d0f6      	beq.n	366dae <_ZN18TouchScreenAndroid10touchEndedEffdiffl+0x1e>
  366dc0:	990f      	ldr	r1, [sp, #60]
  366dc2:	1c28      	adds	r0, r5, #0
  366dc4:	f000 fd40 	bl	367848 <_ZN15TouchScreenBase5getIDEl>
  366dc8:	4b0c      	ldr	r3, [pc, #48]	(366dfc <_ZN18TouchScreenAndroid10touchEndedEffdiffl+0x6c>)
  366dca:	4682      	mov	sl, r0
  366dcc:	1c30      	adds	r0, r6, #0
  366dce:	58e3      	ldr	r3, [r4, r3]
  366dd0:	3308      	adds	r3, #8
  366dd2:	9300      	str	r3, [sp, #0]
  366dd4:	f717 edde 	blx	27e994 <_stack+0x1fe994>
  366dd8:	466b      	mov	r3, sp
  366dda:	8098      	strh	r0, [r3, #4]
  366ddc:	1c38      	adds	r0, r7, #0
  366dde:	f717 edda 	blx	27e994 <_stack+0x1fe994>
  366de2:	466b      	mov	r3, sp
  366de4:	80d8      	strh	r0, [r3, #6]
  366de6:	4668      	mov	r0, sp
  366de8:	f000 fe46 	bl	367a78 <_ZN15TouchScreenBase12ConvertCoordER7Point2DIsE>
  366dec:	1c28      	adds	r0, r5, #0
  366dee:	4669      	mov	r1, sp
  366df0:	4652      	mov	r2, sl
  366df2:	f000 fb1f 	bl	367434 <_ZN15TouchScreenBase10touchEndedERK7Point2DIsEl>
  366df6:	e7da      	b.n	366dae <_ZN18TouchScreenAndroid10touchEndedEffdiffl+0x1e>
  366df8:	0030cde2 	.word	0x0030cde2
  366dfc:	00001940 	.word	0x00001940
