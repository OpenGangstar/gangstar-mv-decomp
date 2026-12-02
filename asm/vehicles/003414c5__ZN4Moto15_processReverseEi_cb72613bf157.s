/* _ZN4Moto15_processReverseEi
 * Moto::_processReverse(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61855
 * Address: 0x003414c5  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61855
 * Status: analysis listing
 */

003414c4 <_ZN4Moto15_processReverseEi>:
  3414c4:	b530      	push	{r4, r5, lr}
  3414c6:	23a0      	movs	r3, #160
  3414c8:	009b      	lsls	r3, r3, #2
  3414ca:	1c04      	adds	r4, r0, #0
  3414cc:	58c0      	ldr	r0, [r0, r3]
  3414ce:	b085      	sub	sp, #20
  3414d0:	2800      	cmp	r0, #0
  3414d2:	d003      	beq.n	3414dc <_ZN4Moto15_processReverseEi+0x18>
  3414d4:	4b0d      	ldr	r3, [pc, #52]	(34150c <_ZN4Moto15_processReverseEi+0x48>)
  3414d6:	58c3      	ldr	r3, [r0, r3]
  3414d8:	2b00      	cmp	r3, #0
  3414da:	d009      	beq.n	3414f0 <_ZN4Moto15_processReverseEi+0x2c>
  3414dc:	2290      	movs	r2, #144
  3414de:	58a2      	ldr	r2, [r4, r2]
  3414e0:	2180      	movs	r1, #128
  3414e2:	0609      	lsls	r1, r1, #24
  3414e4:	23d6      	movs	r3, #214
  3414e6:	005b      	lsls	r3, r3, #1
  3414e8:	1852      	adds	r2, r2, r1
  3414ea:	b005      	add	sp, #20
  3414ec:	50e2      	str	r2, [r4, r3]
  3414ee:	bd30      	pop	{r4, r5, pc}
  3414f0:	6801      	ldr	r1, [r0, #0]
  3414f2:	2506      	movs	r5, #6
  3414f4:	9500      	str	r5, [sp, #0]
  3414f6:	22c4      	movs	r2, #196
  3414f8:	257d      	movs	r5, #125
  3414fa:	0052      	lsls	r2, r2, #1
  3414fc:	9501      	str	r5, [sp, #4]
  3414fe:	9302      	str	r3, [sp, #8]
  341500:	588d      	ldr	r5, [r1, r2]
  341502:	22fe      	movs	r2, #254
  341504:	219e      	movs	r1, #158
  341506:	0592      	lsls	r2, r2, #22
  341508:	47a8      	blx	r5
  34150a:	e7e7      	b.n	3414dc <_ZN4Moto15_processReverseEi+0x18>
  34150c:	0000064c 	.word	0x0000064c
