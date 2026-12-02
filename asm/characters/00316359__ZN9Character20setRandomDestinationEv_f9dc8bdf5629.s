/* _ZN9Character20setRandomDestinationEv
 * Character::setRandomDestination()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50860
 * Address: 0x00316359  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50860
 * Status: analysis listing
 */

00316358 <_ZN9Character20setRandomDestinationEv>:
  316358:	b5f0      	push	{r4, r5, r6, r7, lr}
  31635a:	4b1d      	ldr	r3, [pc, #116]	(3163d0 <_ZN9Character20setRandomDestinationEv+0x78>)
  31635c:	b08f      	sub	sp, #60
  31635e:	1c04      	adds	r4, r0, #0
  316360:	58c3      	ldr	r3, [r0, r3]
  316362:	055a      	lsls	r2, r3, #21
  316364:	d415      	bmi.n	316392 <_ZN9Character20setRandomDestinationEv+0x3a>
  316366:	6823      	ldr	r3, [r4, #0]
  316368:	69a7      	ldr	r7, [r4, #24]
  31636a:	ae05      	add	r6, sp, #20
  31636c:	6ddb      	ldr	r3, [r3, #92]
  31636e:	1c30      	adds	r0, r6, #0
  316370:	1c21      	adds	r1, r4, #0
  316372:	ad02      	add	r5, sp, #8
  316374:	4798      	blx	r3
  316376:	1c28      	adds	r0, r5, #0
  316378:	1c39      	adds	r1, r7, #0
  31637a:	2200      	movs	r2, #0
  31637c:	2300      	movs	r3, #0
  31637e:	9600      	str	r6, [sp, #0]
  316380:	f79a fb96 	bl	2b0ab0 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE>
  316384:	1c20      	adds	r0, r4, #0
  316386:	1c29      	adds	r1, r5, #0
  316388:	2264      	movs	r2, #100
  31638a:	f7f6 f971 	bl	30c670 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEi>
  31638e:	b00f      	add	sp, #60
  316390:	bdf0      	pop	{r4, r5, r6, r7, pc}
  316392:	6802      	ldr	r2, [r0, #0]
  316394:	2386      	movs	r3, #134
  316396:	005b      	lsls	r3, r3, #1
  316398:	58d3      	ldr	r3, [r2, r3]
  31639a:	4798      	blx	r3
  31639c:	2800      	cmp	r0, #0
  31639e:	d0e2      	beq.n	316366 <_ZN9Character20setRandomDestinationEv+0xe>
  3163a0:	23ab      	movs	r3, #171
  3163a2:	00db      	lsls	r3, r3, #3
  3163a4:	58e1      	ldr	r1, [r4, r3]
  3163a6:	ae0b      	add	r6, sp, #44
  3163a8:	1c30      	adds	r0, r6, #0
  3163aa:	680b      	ldr	r3, [r1, #0]
  3163ac:	698f      	ldr	r7, [r1, #24]
  3163ae:	ad08      	add	r5, sp, #32
  3163b0:	6ddb      	ldr	r3, [r3, #92]
  3163b2:	4798      	blx	r3
  3163b4:	1c28      	adds	r0, r5, #0
  3163b6:	1c39      	adds	r1, r7, #0
  3163b8:	2200      	movs	r2, #0
  3163ba:	2301      	movs	r3, #1
  3163bc:	9600      	str	r6, [sp, #0]
  3163be:	f79a fb77 	bl	2b0ab0 <_ZN16PhysicAttributes16GetNextRandomPosEiiN6glitch4core8vector3dIfEE>
  3163c2:	22fa      	movs	r2, #250
  3163c4:	1c20      	adds	r0, r4, #0
  3163c6:	1c29      	adds	r1, r5, #0
  3163c8:	0052      	lsls	r2, r2, #1
  3163ca:	f7f6 f951 	bl	30c670 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEi>
  3163ce:	e7de      	b.n	31638e <_ZN9Character20setRandomDestinationEv+0x36>
  3163d0:	00000584 	.word	0x00000584
