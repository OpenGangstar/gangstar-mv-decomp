/* _Z9lerpColorRN6glitch5video6SColorERKS1_S4_f
 * lerpColor(glitch::video::SColor&, glitch::video::SColor const&, glitch::video::SColor const&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47423
 * Address: 0x0031e14d  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:lerpColor; source-marker subsystem differs:world
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47423
 * Status: analysis listing
 */

0031e14c <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>:
  31e14c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  31e14e:	4657      	mov	r7, sl
  31e150:	4646      	mov	r6, r8
  31e152:	b4c0      	push	{r6, r7}
  31e154:	1c1c      	adds	r4, r3, #0
  31e156:	78cb      	ldrb	r3, [r1, #3]
  31e158:	1c07      	adds	r7, r0, #0
  31e15a:	1c15      	adds	r5, r2, #0
  31e15c:	1c18      	adds	r0, r3, #0
  31e15e:	1c0e      	adds	r6, r1, #0
  31e160:	4698      	mov	r8, r3
  31e162:	f760 ee16 	blx	27ed90 <_stack+0x1fed90>
  31e166:	4682      	mov	sl, r0
  31e168:	78e8      	ldrb	r0, [r5, #3]
  31e16a:	4643      	mov	r3, r8
  31e16c:	1ac0      	subs	r0, r0, r3
  31e16e:	f760 ee10 	blx	27ed90 <_stack+0x1fed90>
  31e172:	1c01      	adds	r1, r0, #0
  31e174:	1c20      	adds	r0, r4, #0
  31e176:	f761 e80a 	blx	27f18c <_stack+0x1ff18c>
  31e17a:	1c01      	adds	r1, r0, #0
  31e17c:	4650      	mov	r0, sl
  31e17e:	f760 ef2e 	blx	27efdc <_stack+0x1fefdc>
  31e182:	f058 ee54 	blx	376e2c <__aeabi_f2uiz>
  31e186:	70f8      	strb	r0, [r7, #3]
  31e188:	7833      	ldrb	r3, [r6, #0]
  31e18a:	1c18      	adds	r0, r3, #0
  31e18c:	4698      	mov	r8, r3
  31e18e:	f760 ee00 	blx	27ed90 <_stack+0x1fed90>
  31e192:	4682      	mov	sl, r0
  31e194:	7828      	ldrb	r0, [r5, #0]
  31e196:	4643      	mov	r3, r8
  31e198:	1ac0      	subs	r0, r0, r3
  31e19a:	f760 edfa 	blx	27ed90 <_stack+0x1fed90>
  31e19e:	1c01      	adds	r1, r0, #0
  31e1a0:	1c20      	adds	r0, r4, #0
  31e1a2:	f760 eff4 	blx	27f18c <_stack+0x1ff18c>
  31e1a6:	1c01      	adds	r1, r0, #0
  31e1a8:	4650      	mov	r0, sl
  31e1aa:	f760 ef18 	blx	27efdc <_stack+0x1fefdc>
  31e1ae:	f058 ee3e 	blx	376e2c <__aeabi_f2uiz>
  31e1b2:	7038      	strb	r0, [r7, #0]
  31e1b4:	7873      	ldrb	r3, [r6, #1]
  31e1b6:	1c18      	adds	r0, r3, #0
  31e1b8:	4698      	mov	r8, r3
  31e1ba:	f760 edea 	blx	27ed90 <_stack+0x1fed90>
  31e1be:	4682      	mov	sl, r0
  31e1c0:	7868      	ldrb	r0, [r5, #1]
  31e1c2:	4643      	mov	r3, r8
  31e1c4:	1ac0      	subs	r0, r0, r3
  31e1c6:	f760 ede4 	blx	27ed90 <_stack+0x1fed90>
  31e1ca:	1c01      	adds	r1, r0, #0
  31e1cc:	1c20      	adds	r0, r4, #0
  31e1ce:	f760 efde 	blx	27f18c <_stack+0x1ff18c>
  31e1d2:	1c01      	adds	r1, r0, #0
  31e1d4:	4650      	mov	r0, sl
  31e1d6:	f760 ef02 	blx	27efdc <_stack+0x1fefdc>
  31e1da:	f058 ee28 	blx	376e2c <__aeabi_f2uiz>
  31e1de:	7078      	strb	r0, [r7, #1]
  31e1e0:	78b6      	ldrb	r6, [r6, #2]
  31e1e2:	1c30      	adds	r0, r6, #0
  31e1e4:	f760 edd4 	blx	27ed90 <_stack+0x1fed90>
  31e1e8:	4680      	mov	r8, r0
  31e1ea:	78a8      	ldrb	r0, [r5, #2]
  31e1ec:	1b80      	subs	r0, r0, r6
  31e1ee:	f760 edd0 	blx	27ed90 <_stack+0x1fed90>
  31e1f2:	1c01      	adds	r1, r0, #0
  31e1f4:	1c20      	adds	r0, r4, #0
  31e1f6:	f760 efca 	blx	27f18c <_stack+0x1ff18c>
  31e1fa:	1c01      	adds	r1, r0, #0
  31e1fc:	4640      	mov	r0, r8
  31e1fe:	f760 eeee 	blx	27efdc <_stack+0x1fefdc>
  31e202:	f058 ee14 	blx	376e2c <__aeabi_f2uiz>
  31e206:	70b8      	strb	r0, [r7, #2]
  31e208:	bc0c      	pop	{r2, r3}
  31e20a:	4690      	mov	r8, r2
  31e20c:	469a      	mov	sl, r3
  31e20e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
