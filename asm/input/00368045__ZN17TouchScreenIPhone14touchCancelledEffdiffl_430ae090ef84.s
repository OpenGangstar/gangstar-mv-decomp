/* _ZN17TouchScreenIPhone14touchCancelledEffdiffl
 * TouchScreenIPhone::touchCancelled(float, float, double, int, float, float, long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67127
 * Address: 0x00368045  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenIPhone
 * Source file candidate: TouchScreenIPhone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67127
 * Status: analysis listing
 */

00368044 <_ZN17TouchScreenIPhone14touchCancelledEffdiffl>:
  368044:	b5f0      	push	{r4, r5, r6, r7, lr}
  368046:	4657      	mov	r7, sl
  368048:	4646      	mov	r6, r8
  36804a:	b4c0      	push	{r6, r7}
  36804c:	b083      	sub	sp, #12
  36804e:	1c0f      	adds	r7, r1, #0
  368050:	990f      	ldr	r1, [sp, #60]
  368052:	4690      	mov	r8, r2
  368054:	1c06      	adds	r6, r0, #0
  368056:	f7ff fbf7 	bl	367848 <_ZN15TouchScreenBase5getIDEl>
  36805a:	4d0e      	ldr	r5, [pc, #56]	(368094 <_ZN17TouchScreenIPhone14touchCancelledEffdiffl+0x50>)
  36805c:	4b0e      	ldr	r3, [pc, #56]	(368098 <_ZN17TouchScreenIPhone14touchCancelledEffdiffl+0x54>)
  36805e:	4682      	mov	sl, r0
  368060:	447d      	add	r5, pc
  368062:	58eb      	ldr	r3, [r5, r3]
  368064:	1c38      	adds	r0, r7, #0
  368066:	466c      	mov	r4, sp
  368068:	3308      	adds	r3, #8
  36806a:	9300      	str	r3, [sp, #0]
  36806c:	f716 ec92 	blx	27e994 <_stack+0x1fe994>
  368070:	80a0      	strh	r0, [r4, #4]
  368072:	4640      	mov	r0, r8
  368074:	f716 ec8e 	blx	27e994 <_stack+0x1fe994>
  368078:	80e0      	strh	r0, [r4, #6]
  36807a:	4668      	mov	r0, sp
  36807c:	f7ff fcfc 	bl	367a78 <_ZN15TouchScreenBase12ConvertCoordER7Point2DIsE>
  368080:	1c30      	adds	r0, r6, #0
  368082:	4669      	mov	r1, sp
  368084:	4652      	mov	r2, sl
  368086:	f7ff f9eb 	bl	367460 <_ZN15TouchScreenBase14touchCancelledERK7Point2DIsEl>
  36808a:	b003      	add	sp, #12
  36808c:	bc0c      	pop	{r2, r3}
  36808e:	4690      	mov	r8, r2
  368090:	469a      	mov	sl, r3
  368092:	bdf0      	pop	{r4, r5, r6, r7, pc}
  368094:	0030bb24 	.word	0x0030bb24
  368098:	00001940 	.word	0x00001940
