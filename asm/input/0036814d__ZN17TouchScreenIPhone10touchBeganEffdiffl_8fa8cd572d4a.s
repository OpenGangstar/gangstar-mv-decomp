/* _ZN17TouchScreenIPhone10touchBeganEffdiffl
 * TouchScreenIPhone::touchBegan(float, float, double, int, float, float, long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55767
 * Address: 0x0036814d  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenIPhone
 * Source file candidate: TouchScreenIPhone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55767
 * Status: analysis listing
 */

0036814c <_ZN17TouchScreenIPhone10touchBeganEffdiffl>:
  36814c:	b5f0      	push	{r4, r5, r6, r7, lr}
  36814e:	4657      	mov	r7, sl
  368150:	4646      	mov	r6, r8
  368152:	b4c0      	push	{r6, r7}
  368154:	b083      	sub	sp, #12
  368156:	1c0f      	adds	r7, r1, #0
  368158:	990f      	ldr	r1, [sp, #60]
  36815a:	4690      	mov	r8, r2
  36815c:	1c06      	adds	r6, r0, #0
  36815e:	f7ff fb73 	bl	367848 <_ZN15TouchScreenBase5getIDEl>
  368162:	4d0e      	ldr	r5, [pc, #56]	(36819c <_ZN17TouchScreenIPhone10touchBeganEffdiffl+0x50>)
  368164:	4b0e      	ldr	r3, [pc, #56]	(3681a0 <_ZN17TouchScreenIPhone10touchBeganEffdiffl+0x54>)
  368166:	4682      	mov	sl, r0
  368168:	447d      	add	r5, pc
  36816a:	58eb      	ldr	r3, [r5, r3]
  36816c:	1c38      	adds	r0, r7, #0
  36816e:	466c      	mov	r4, sp
  368170:	3308      	adds	r3, #8
  368172:	9300      	str	r3, [sp, #0]
  368174:	f716 ec0e 	blx	27e994 <_stack+0x1fe994>
  368178:	80a0      	strh	r0, [r4, #4]
  36817a:	4640      	mov	r0, r8
  36817c:	f716 ec0a 	blx	27e994 <_stack+0x1fe994>
  368180:	80e0      	strh	r0, [r4, #6]
  368182:	4668      	mov	r0, sp
  368184:	f7ff fc78 	bl	367a78 <_ZN15TouchScreenBase12ConvertCoordER7Point2DIsE>
  368188:	1c30      	adds	r0, r6, #0
  36818a:	4669      	mov	r1, sp
  36818c:	4652      	mov	r2, sl
  36818e:	f7ff f8b5 	bl	3672fc <_ZN15TouchScreenBase10touchBeganERK7Point2DIsEl>
  368192:	b003      	add	sp, #12
  368194:	bc0c      	pop	{r2, r3}
  368196:	4690      	mov	r8, r2
  368198:	469a      	mov	sl, r3
  36819a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36819c:	0030ba1c 	.word	0x0030ba1c
  3681a0:	00001940 	.word	0x00001940
