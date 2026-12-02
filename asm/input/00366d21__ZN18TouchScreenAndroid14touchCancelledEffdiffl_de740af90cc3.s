/* _ZN18TouchScreenAndroid14touchCancelledEffdiffl
 * TouchScreenAndroid::touchCancelled(float, float, double, int, float, float, long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57649
 * Address: 0x00366d21  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenAndroid
 * Source file candidate: TouchScreenAndroid.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57649
 * Status: analysis listing
 */

00366d20 <_ZN18TouchScreenAndroid14touchCancelledEffdiffl>:
  366d20:	b5f0      	push	{r4, r5, r6, r7, lr}
  366d22:	4657      	mov	r7, sl
  366d24:	4646      	mov	r6, r8
  366d26:	b4c0      	push	{r6, r7}
  366d28:	23e8      	movs	r3, #232
  366d2a:	005b      	lsls	r3, r3, #1
  366d2c:	4c16      	ldr	r4, [pc, #88]	(366d88 <_ZN18TouchScreenAndroid14touchCancelledEffdiffl+0x68>)
  366d2e:	5cc3      	ldrb	r3, [r0, r3]
  366d30:	b083      	sub	sp, #12
  366d32:	447c      	add	r4, pc
  366d34:	1c05      	adds	r5, r0, #0
  366d36:	1c0e      	adds	r6, r1, #0
  366d38:	1c17      	adds	r7, r2, #0
  366d3a:	2b00      	cmp	r3, #0
  366d3c:	d104      	bne.n	366d48 <_ZN18TouchScreenAndroid14touchCancelledEffdiffl+0x28>
  366d3e:	b003      	add	sp, #12
  366d40:	bc0c      	pop	{r2, r3}
  366d42:	4690      	mov	r8, r2
  366d44:	469a      	mov	sl, r3
  366d46:	bdf0      	pop	{r4, r5, r6, r7, pc}
  366d48:	f7ff ffda 	bl	366d00 <_Z28isAcceptingInteractionEventsv>
  366d4c:	2800      	cmp	r0, #0
  366d4e:	d0f6      	beq.n	366d3e <_ZN18TouchScreenAndroid14touchCancelledEffdiffl+0x1e>
  366d50:	990f      	ldr	r1, [sp, #60]
  366d52:	1c28      	adds	r0, r5, #0
  366d54:	f000 fd78 	bl	367848 <_ZN15TouchScreenBase5getIDEl>
  366d58:	4b0c      	ldr	r3, [pc, #48]	(366d8c <_ZN18TouchScreenAndroid14touchCancelledEffdiffl+0x6c>)
  366d5a:	4682      	mov	sl, r0
  366d5c:	1c30      	adds	r0, r6, #0
  366d5e:	58e3      	ldr	r3, [r4, r3]
  366d60:	3308      	adds	r3, #8
  366d62:	9300      	str	r3, [sp, #0]
  366d64:	f717 ee16 	blx	27e994 <_stack+0x1fe994>
  366d68:	466b      	mov	r3, sp
  366d6a:	8098      	strh	r0, [r3, #4]
  366d6c:	1c38      	adds	r0, r7, #0
  366d6e:	f717 ee12 	blx	27e994 <_stack+0x1fe994>
  366d72:	466b      	mov	r3, sp
  366d74:	80d8      	strh	r0, [r3, #6]
  366d76:	4668      	mov	r0, sp
  366d78:	f000 fe7e 	bl	367a78 <_ZN15TouchScreenBase12ConvertCoordER7Point2DIsE>
  366d7c:	1c28      	adds	r0, r5, #0
  366d7e:	4669      	mov	r1, sp
  366d80:	4652      	mov	r2, sl
  366d82:	f000 fb6d 	bl	367460 <_ZN15TouchScreenBase14touchCancelledERK7Point2DIsEl>
  366d86:	e7da      	b.n	366d3e <_ZN18TouchScreenAndroid14touchCancelledEffdiffl+0x1e>
  366d88:	0030ce52 	.word	0x0030ce52
  366d8c:	00001940 	.word	0x00001940
