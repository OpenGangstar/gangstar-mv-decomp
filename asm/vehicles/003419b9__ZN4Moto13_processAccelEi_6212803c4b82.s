/* _ZN4Moto13_processAccelEi
 * Moto::_processAccel(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68480
 * Address: 0x003419b9  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68480
 * Status: analysis listing
 */

003419b8 <_ZN4Moto13_processAccelEi>:
  3419b8:	b530      	push	{r4, r5, lr}
  3419ba:	b085      	sub	sp, #20
  3419bc:	1c04      	adds	r4, r0, #0
  3419be:	f004 faad 	bl	345f1c <_ZN7Vehicle13_processAccelEi>
  3419c2:	238b      	movs	r3, #139
  3419c4:	00db      	lsls	r3, r3, #3
  3419c6:	5ce3      	ldrb	r3, [r4, r3]
  3419c8:	2b00      	cmp	r3, #0
  3419ca:	d111      	bne.n	3419f0 <_ZN4Moto13_processAccelEi+0x38>
  3419cc:	23a0      	movs	r3, #160
  3419ce:	009b      	lsls	r3, r3, #2
  3419d0:	58e0      	ldr	r0, [r4, r3]
  3419d2:	2800      	cmp	r0, #0
  3419d4:	d00c      	beq.n	3419f0 <_ZN4Moto13_processAccelEi+0x38>
  3419d6:	238a      	movs	r3, #138
  3419d8:	00db      	lsls	r3, r3, #3
  3419da:	5ce3      	ldrb	r3, [r4, r3]
  3419dc:	2b00      	cmp	r3, #0
  3419de:	d107      	bne.n	3419f0 <_ZN4Moto13_processAccelEi+0x38>
  3419e0:	4b0b      	ldr	r3, [pc, #44]	(341a10 <_ZN4Moto13_processAccelEi+0x58>)
  3419e2:	58c3      	ldr	r3, [r0, r3]
  3419e4:	2b00      	cmp	r3, #0
  3419e6:	d005      	beq.n	3419f4 <_ZN4Moto13_processAccelEi+0x3c>
  3419e8:	238b      	movs	r3, #139
  3419ea:	00db      	lsls	r3, r3, #3
  3419ec:	2201      	movs	r2, #1
  3419ee:	54e2      	strb	r2, [r4, r3]
  3419f0:	b005      	add	sp, #20
  3419f2:	bd30      	pop	{r4, r5, pc}
  3419f4:	6801      	ldr	r1, [r0, #0]
  3419f6:	2506      	movs	r5, #6
  3419f8:	9500      	str	r5, [sp, #0]
  3419fa:	22c4      	movs	r2, #196
  3419fc:	257d      	movs	r5, #125
  3419fe:	0052      	lsls	r2, r2, #1
  341a00:	9501      	str	r5, [sp, #4]
  341a02:	9302      	str	r3, [sp, #8]
  341a04:	588d      	ldr	r5, [r1, r2]
  341a06:	22fe      	movs	r2, #254
  341a08:	219c      	movs	r1, #156
  341a0a:	0592      	lsls	r2, r2, #22
  341a0c:	47a8      	blx	r5
  341a0e:	e7eb      	b.n	3419e8 <_ZN4Moto13_processAccelEi+0x30>
  341a10:	0000064c 	.word	0x0000064c
