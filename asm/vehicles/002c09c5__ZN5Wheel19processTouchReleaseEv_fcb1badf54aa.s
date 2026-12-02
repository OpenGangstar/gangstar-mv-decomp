/* _ZN5Wheel19processTouchReleaseEv
 * Wheel::processTouchRelease()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67532
 * Address: 0x002c09c5  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Wheel
 * Source file candidate: Wheel.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67532
 * Status: analysis listing
 */

002c09c4 <_ZN5Wheel19processTouchReleaseEv>:
  2c09c4:	b570      	push	{r4, r5, r6, lr}
  2c09c6:	68c2      	ldr	r2, [r0, #12]
  2c09c8:	4b12      	ldr	r3, [pc, #72]	(2c0a14 <_ZN5Wheel19processTouchReleaseEv+0x50>)
  2c09ca:	2103      	movs	r1, #3
  2c09cc:	4011      	ands	r1, r2
  2c09ce:	447b      	add	r3, pc
  2c09d0:	b084      	sub	sp, #16
  2c09d2:	1c04      	adds	r4, r0, #0
  2c09d4:	2903      	cmp	r1, #3
  2c09d6:	d111      	bne.n	2c09fc <_ZN5Wheel19processTouchReleaseEv+0x38>
  2c09d8:	4a0f      	ldr	r2, [pc, #60]	(2c0a18 <_ZN5Wheel19processTouchReleaseEv+0x54>)
  2c09da:	6de5      	ldr	r5, [r4, #92]
  2c09dc:	4669      	mov	r1, sp
  2c09de:	589a      	ldr	r2, [r3, r2]
  2c09e0:	6810      	ldr	r0, [r2, #0]
  2c09e2:	2258      	movs	r2, #88
  2c09e4:	5ca6      	ldrb	r6, [r4, r2]
  2c09e6:	220f      	movs	r2, #15
  2c09e8:	9201      	str	r2, [sp, #4]
  2c09ea:	4a0c      	ldr	r2, [pc, #48]	(2c0a1c <_ZN5Wheel19processTouchReleaseEv+0x58>)
  2c09ec:	720e      	strb	r6, [r1, #8]
  2c09ee:	60cd      	str	r5, [r1, #12]
  2c09f0:	589a      	ldr	r2, [r3, r2]
  2c09f2:	3208      	adds	r2, #8
  2c09f4:	9200      	str	r2, [sp, #0]
  2c09f6:	f0b0 fb01 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  2c09fa:	68e2      	ldr	r2, [r4, #12]
  2c09fc:	07d3      	lsls	r3, r2, #31
  2c09fe:	d506      	bpl.n	2c0a0e <_ZN5Wheel19processTouchReleaseEv+0x4a>
  2c0a00:	2302      	movs	r3, #2
  2c0a02:	439a      	bics	r2, r3
  2c0a04:	2300      	movs	r3, #0
  2c0a06:	6423      	str	r3, [r4, #64]
  2c0a08:	23ff      	movs	r3, #255
  2c0a0a:	60e2      	str	r2, [r4, #12]
  2c0a0c:	6563      	str	r3, [r4, #84]
  2c0a0e:	b004      	add	sp, #16
  2c0a10:	bd70      	pop	{r4, r5, r6, pc}
  2c0a12:	46c0      	nop			(mov r8, r8)
  2c0a14:	003b31b6 	.word	0x003b31b6
  2c0a18:	00000504 	.word	0x00000504
  2c0a1c:	000028d8 	.word	0x000028d8
