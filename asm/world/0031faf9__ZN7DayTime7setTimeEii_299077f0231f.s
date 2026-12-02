/* _ZN7DayTime7setTimeEii
 * DayTime::setTime(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59248
 * Address: 0x0031faf9  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59248
 * Status: analysis listing
 */

0031faf8 <_ZN7DayTime7setTimeEii>:
  31faf8:	b570      	push	{r4, r5, r6, lr}
  31fafa:	1c04      	adds	r4, r0, #0
  31fafc:	1c0e      	adds	r6, r1, #0
  31fafe:	1c10      	adds	r0, r2, #0
  31fb00:	213c      	movs	r1, #60
  31fb02:	f75f e916 	blx	27ed30 <_stack+0x1fed30>
  31fb06:	4d06      	ldr	r5, [pc, #24]	(31fb20 <_ZN7DayTime7setTimeEii+0x28>)
  31fb08:	1c30      	adds	r0, r6, #0
  31fb0a:	434d      	muls	r5, r1
  31fb0c:	2118      	movs	r1, #24
  31fb0e:	f75f e910 	blx	27ed30 <_stack+0x1fed30>
  31fb12:	4b04      	ldr	r3, [pc, #16]	(31fb24 <_ZN7DayTime7setTimeEii+0x2c>)
  31fb14:	4359      	muls	r1, r3
  31fb16:	186d      	adds	r5, r5, r1
  31fb18:	60a5      	str	r5, [r4, #8]
  31fb1a:	17ed      	asrs	r5, r5, #31
  31fb1c:	60e5      	str	r5, [r4, #12]
  31fb1e:	bd70      	pop	{r4, r5, r6, pc}
  31fb20:	0000ea60 	.word	0x0000ea60
  31fb24:	0036ee80 	.word	0x0036ee80
