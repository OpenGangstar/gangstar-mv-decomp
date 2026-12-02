/* _ZN9GS3DStuff9drawPointE6b2Vec2ffN6glitch5video6SColorE
 * GS3DStuff::drawPoint(b2Vec2, float, float, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59451
 * Address: 0x002929b5  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59451
 * Status: analysis listing
 */

002929b4 <_ZN9GS3DStuff9drawPointE6b2Vec2ffN6glitch5video6SColorE>:
  2929b4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2929b6:	b087      	sub	sp, #28
  2929b8:	9000      	str	r0, [sp, #0]
  2929ba:	9800      	ldr	r0, [sp, #0]
  2929bc:	9101      	str	r1, [sp, #4]
  2929be:	490c      	ldr	r1, [pc, #48]	(2929f0 <_ZN9GS3DStuff9drawPointE6b2Vec2ffN6glitch5video6SColorE+0x3c>)
  2929c0:	1c15      	adds	r5, r2, #0
  2929c2:	1c1f      	adds	r7, r3, #0
  2929c4:	f7ec ebe2 	blx	27f18c <_stack+0x1ff18c>
  2929c8:	466c      	mov	r4, sp
  2929ca:	6866      	ldr	r6, [r4, #4]
  2929cc:	4908      	ldr	r1, [pc, #32]	(2929f0 <_ZN9GS3DStuff9drawPointE6b2Vec2ffN6glitch5video6SColorE+0x3c>)
  2929ce:	9003      	str	r0, [sp, #12]
  2929d0:	1c30      	adds	r0, r6, #0
  2929d2:	f7ec ebdc 	blx	27f18c <_stack+0x1ff18c>
  2929d6:	ac03      	add	r4, sp, #12
  2929d8:	2300      	movs	r3, #0
  2929da:	6060      	str	r0, [r4, #4]
  2929dc:	60a3      	str	r3, [r4, #8]
  2929de:	1c29      	adds	r1, r5, #0
  2929e0:	1c3a      	adds	r2, r7, #0
  2929e2:	9b0c      	ldr	r3, [sp, #48]
  2929e4:	1c20      	adds	r0, r4, #0
  2929e6:	f7ff ff9f 	bl	292928 <_ZN9GS3DStuff9drawPointEN6glitch4core8vector3dIfEEffNS0_5video6SColorE>
  2929ea:	b007      	add	sp, #28
  2929ec:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2929ee:	46c0      	nop			(mov r8, r8)
  2929f0:	42c80000 	.word	0x42c80000
