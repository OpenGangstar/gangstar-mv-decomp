/* _Z9lerpColorRN3glf10color_argbERKS0_S3_f
 * lerpColor(glf::color_argb&, glf::color_argb const&, glf::color_argb const&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58460
 * Address: 0x0031e29d  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:lerpColor; source-marker subsystem differs:world
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58460
 * Status: analysis listing
 */

0031e29c <_Z9lerpColorRN3glf10color_argbERKS0_S3_f>:
  31e29c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  31e29e:	4657      	mov	r7, sl
  31e2a0:	4646      	mov	r6, r8
  31e2a2:	b4c0      	push	{r6, r7}
  31e2a4:	1c1c      	adds	r4, r3, #0
  31e2a6:	780b      	ldrb	r3, [r1, #0]
  31e2a8:	1c07      	adds	r7, r0, #0
  31e2aa:	1c15      	adds	r5, r2, #0
  31e2ac:	1c18      	adds	r0, r3, #0
  31e2ae:	1c0e      	adds	r6, r1, #0
  31e2b0:	4698      	mov	r8, r3
  31e2b2:	f760 ed6e 	blx	27ed90 <_stack+0x1fed90>
  31e2b6:	4682      	mov	sl, r0
  31e2b8:	7828      	ldrb	r0, [r5, #0]
  31e2ba:	4643      	mov	r3, r8
  31e2bc:	1ac0      	subs	r0, r0, r3
  31e2be:	f760 ed68 	blx	27ed90 <_stack+0x1fed90>
  31e2c2:	1c01      	adds	r1, r0, #0
  31e2c4:	1c20      	adds	r0, r4, #0
  31e2c6:	f760 ef62 	blx	27f18c <_stack+0x1ff18c>
  31e2ca:	1c01      	adds	r1, r0, #0
  31e2cc:	4650      	mov	r0, sl
  31e2ce:	f760 ee86 	blx	27efdc <_stack+0x1fefdc>
  31e2d2:	f058 edac 	blx	376e2c <__aeabi_f2uiz>
  31e2d6:	7038      	strb	r0, [r7, #0]
  31e2d8:	7873      	ldrb	r3, [r6, #1]
  31e2da:	1c18      	adds	r0, r3, #0
  31e2dc:	4698      	mov	r8, r3
  31e2de:	f760 ed58 	blx	27ed90 <_stack+0x1fed90>
  31e2e2:	4682      	mov	sl, r0
  31e2e4:	7868      	ldrb	r0, [r5, #1]
  31e2e6:	4643      	mov	r3, r8
  31e2e8:	1ac0      	subs	r0, r0, r3
  31e2ea:	f760 ed52 	blx	27ed90 <_stack+0x1fed90>
  31e2ee:	1c01      	adds	r1, r0, #0
  31e2f0:	1c20      	adds	r0, r4, #0
  31e2f2:	f760 ef4c 	blx	27f18c <_stack+0x1ff18c>
  31e2f6:	1c01      	adds	r1, r0, #0
  31e2f8:	4650      	mov	r0, sl
  31e2fa:	f760 ee70 	blx	27efdc <_stack+0x1fefdc>
  31e2fe:	f058 ed96 	blx	376e2c <__aeabi_f2uiz>
  31e302:	7078      	strb	r0, [r7, #1]
  31e304:	78b3      	ldrb	r3, [r6, #2]
  31e306:	1c18      	adds	r0, r3, #0
  31e308:	4698      	mov	r8, r3
  31e30a:	f760 ed42 	blx	27ed90 <_stack+0x1fed90>
  31e30e:	4682      	mov	sl, r0
  31e310:	78a8      	ldrb	r0, [r5, #2]
  31e312:	4643      	mov	r3, r8
  31e314:	1ac0      	subs	r0, r0, r3
  31e316:	f760 ed3c 	blx	27ed90 <_stack+0x1fed90>
  31e31a:	1c01      	adds	r1, r0, #0
  31e31c:	1c20      	adds	r0, r4, #0
  31e31e:	f760 ef36 	blx	27f18c <_stack+0x1ff18c>
  31e322:	1c01      	adds	r1, r0, #0
  31e324:	4650      	mov	r0, sl
  31e326:	f760 ee5a 	blx	27efdc <_stack+0x1fefdc>
  31e32a:	f058 ed80 	blx	376e2c <__aeabi_f2uiz>
  31e32e:	70b8      	strb	r0, [r7, #2]
  31e330:	78f6      	ldrb	r6, [r6, #3]
  31e332:	1c30      	adds	r0, r6, #0
  31e334:	f760 ed2c 	blx	27ed90 <_stack+0x1fed90>
  31e338:	4680      	mov	r8, r0
  31e33a:	78e8      	ldrb	r0, [r5, #3]
  31e33c:	1b80      	subs	r0, r0, r6
  31e33e:	f760 ed28 	blx	27ed90 <_stack+0x1fed90>
  31e342:	1c01      	adds	r1, r0, #0
  31e344:	1c20      	adds	r0, r4, #0
  31e346:	f760 ef22 	blx	27f18c <_stack+0x1ff18c>
  31e34a:	1c01      	adds	r1, r0, #0
  31e34c:	4640      	mov	r0, r8
  31e34e:	f760 ee46 	blx	27efdc <_stack+0x1fefdc>
  31e352:	f058 ed6c 	blx	376e2c <__aeabi_f2uiz>
  31e356:	70f8      	strb	r0, [r7, #3]
  31e358:	bc0c      	pop	{r2, r3}
  31e35a:	4690      	mov	r8, r2
  31e35c:	469a      	mov	sl, r3
  31e35e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
