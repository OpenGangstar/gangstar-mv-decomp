/* _Z19CanHandleMouseEventPN7gameswf9characterE
 * CanHandleMouseEvent(gameswf::character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52013
 * Address: 0x003b14c5  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CanHandleMouseEvent; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52013
 * Status: analysis listing
 */

003b14c4 <_Z19CanHandleMouseEventPN7gameswf9characterE>:
  3b14c4:	b510      	push	{r4, lr}
  3b14c6:	4b12      	ldr	r3, [pc, #72]	(3b1510 <_Z19CanHandleMouseEventPN7gameswf9characterE+0x4c>)
  3b14c8:	1c04      	adds	r4, r0, #0
  3b14ca:	2000      	movs	r0, #0
  3b14cc:	447b      	add	r3, pc
  3b14ce:	2c00      	cmp	r4, #0
  3b14d0:	d014      	beq.n	3b14fc <_Z19CanHandleMouseEventPN7gameswf9characterE+0x38>
  3b14d2:	2244      	movs	r2, #68
  3b14d4:	56a2      	ldrsb	r2, [r4, r2]
  3b14d6:	1c20      	adds	r0, r4, #0
  3b14d8:	3045      	adds	r0, #69
  3b14da:	3201      	adds	r2, #1
  3b14dc:	d015      	beq.n	3b150a <_Z19CanHandleMouseEventPN7gameswf9characterE+0x46>
  3b14de:	490d      	ldr	r1, [pc, #52]	(3b1514 <_Z19CanHandleMouseEventPN7gameswf9characterE+0x50>)
  3b14e0:	1859      	adds	r1, r3, r1
  3b14e2:	f6cd ed94 	blx	27f00c <_stack+0x1ff00c>
  3b14e6:	2800      	cmp	r0, #0
  3b14e8:	d00c      	beq.n	3b1504 <_Z19CanHandleMouseEventPN7gameswf9characterE+0x40>
  3b14ea:	6823      	ldr	r3, [r4, #0]
  3b14ec:	1c20      	adds	r0, r4, #0
  3b14ee:	2102      	movs	r1, #2
  3b14f0:	689b      	ldr	r3, [r3, #8]
  3b14f2:	4798      	blx	r3
  3b14f4:	1c03      	adds	r3, r0, #0
  3b14f6:	2001      	movs	r0, #1
  3b14f8:	2b00      	cmp	r3, #0
  3b14fa:	d100      	bne.n	3b14fe <_Z19CanHandleMouseEventPN7gameswf9characterE+0x3a>
  3b14fc:	bd10      	pop	{r4, pc}
  3b14fe:	23fa      	movs	r3, #250
  3b1500:	5ce0      	ldrb	r0, [r4, r3]
  3b1502:	e7fb      	b.n	3b14fc <_Z19CanHandleMouseEventPN7gameswf9characterE+0x38>
  3b1504:	23ac      	movs	r3, #172
  3b1506:	5ce0      	ldrb	r0, [r4, r3]
  3b1508:	e7f8      	b.n	3b14fc <_Z19CanHandleMouseEventPN7gameswf9characterE+0x38>
  3b150a:	6d20      	ldr	r0, [r4, #80]
  3b150c:	e7e7      	b.n	3b14de <_Z19CanHandleMouseEventPN7gameswf9characterE+0x1a>
  3b150e:	46c0      	nop			(mov r8, r8)
  3b1510:	002c26b8 	.word	0x002c26b8
  3b1514:	fff4feec 	.word	0xfff4feec
