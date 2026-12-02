/* _ZN17TouchScreenIPhone10touchMovedEffdiffl
 * TouchScreenIPhone::touchMoved(float, float, double, int, float, float, long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49184
 * Address: 0x003680f5  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenIPhone
 * Source file candidate: TouchScreenIPhone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49184
 * Status: analysis listing
 */

003680f4 <_ZN17TouchScreenIPhone10touchMovedEffdiffl>:
  3680f4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3680f6:	4657      	mov	r7, sl
  3680f8:	4646      	mov	r6, r8
  3680fa:	b4c0      	push	{r6, r7}
  3680fc:	b083      	sub	sp, #12
  3680fe:	1c0f      	adds	r7, r1, #0
  368100:	990f      	ldr	r1, [sp, #60]
  368102:	4690      	mov	r8, r2
  368104:	1c06      	adds	r6, r0, #0
  368106:	f7ff fb9f 	bl	367848 <_ZN15TouchScreenBase5getIDEl>
  36810a:	4d0e      	ldr	r5, [pc, #56]	(368144 <_ZN17TouchScreenIPhone10touchMovedEffdiffl+0x50>)
  36810c:	4b0e      	ldr	r3, [pc, #56]	(368148 <_ZN17TouchScreenIPhone10touchMovedEffdiffl+0x54>)
  36810e:	4682      	mov	sl, r0
  368110:	447d      	add	r5, pc
  368112:	58eb      	ldr	r3, [r5, r3]
  368114:	1c38      	adds	r0, r7, #0
  368116:	466c      	mov	r4, sp
  368118:	3308      	adds	r3, #8
  36811a:	9300      	str	r3, [sp, #0]
  36811c:	f716 ec3a 	blx	27e994 <_stack+0x1fe994>
  368120:	80a0      	strh	r0, [r4, #4]
  368122:	4640      	mov	r0, r8
  368124:	f716 ec36 	blx	27e994 <_stack+0x1fe994>
  368128:	80e0      	strh	r0, [r4, #6]
  36812a:	4668      	mov	r0, sp
  36812c:	f7ff fca4 	bl	367a78 <_ZN15TouchScreenBase12ConvertCoordER7Point2DIsE>
  368130:	1c30      	adds	r0, r6, #0
  368132:	4669      	mov	r1, sp
  368134:	4652      	mov	r2, sl
  368136:	f7ff f92d 	bl	367394 <_ZN15TouchScreenBase10touchMovedERK7Point2DIsEl>
  36813a:	b003      	add	sp, #12
  36813c:	bc0c      	pop	{r2, r3}
  36813e:	4690      	mov	r8, r2
  368140:	469a      	mov	sl, r3
  368142:	bdf0      	pop	{r4, r5, r6, r7, pc}
  368144:	0030ba74 	.word	0x0030ba74
  368148:	00001940 	.word	0x00001940
