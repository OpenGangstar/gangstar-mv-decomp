/* _ZN7Vehicle13hideOccupantsEv
 * Vehicle::hideOccupants()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53761
 * Address: 0x0034627d  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53761
 * Status: analysis listing
 */

0034627c <_ZN7Vehicle13hideOccupantsEv>:
  34627c:	b5f0      	push	{r4, r5, r6, r7, lr}
  34627e:	4657      	mov	r7, sl
  346280:	464e      	mov	r6, r9
  346282:	4645      	mov	r5, r8
  346284:	b4e0      	push	{r5, r6, r7}
  346286:	23a0      	movs	r3, #160
  346288:	009b      	lsls	r3, r3, #2
  34628a:	1c05      	adds	r5, r0, #0
  34628c:	58c0      	ldr	r0, [r0, r3]
  34628e:	2800      	cmp	r0, #0
  346290:	d007      	beq.n	3462a2 <_ZN7Vehicle13hideOccupantsEv+0x26>
  346292:	6902      	ldr	r2, [r0, #16]
  346294:	2a00      	cmp	r2, #0
  346296:	d004      	beq.n	3462a2 <_ZN7Vehicle13hideOccupantsEv+0x26>
  346298:	238e      	movs	r3, #142
  34629a:	005b      	lsls	r3, r3, #1
  34629c:	58d3      	ldr	r3, [r2, r3]
  34629e:	07d9      	lsls	r1, r3, #31
  3462a0:	d431      	bmi.n	346306 <_ZN7Vehicle13hideOccupantsEv+0x8a>
  3462a2:	4e1c      	ldr	r6, [pc, #112]	(346314 <_ZN7Vehicle13hideOccupantsEv+0x98>)
  3462a4:	2782      	movs	r7, #130
  3462a6:	00ff      	lsls	r7, r7, #3
  3462a8:	59eb      	ldr	r3, [r5, r7]
  3462aa:	59aa      	ldr	r2, [r5, r6]
  3462ac:	4293      	cmp	r3, r2
  3462ae:	d025      	beq.n	3462fc <_ZN7Vehicle13hideOccupantsEv+0x80>
  3462b0:	1ad2      	subs	r2, r2, r3
  3462b2:	1092      	asrs	r2, r2, #2
  3462b4:	2a00      	cmp	r2, #0
  3462b6:	d021      	beq.n	3462fc <_ZN7Vehicle13hideOccupantsEv+0x80>
  3462b8:	218e      	movs	r1, #142
  3462ba:	0049      	lsls	r1, r1, #1
  3462bc:	4688      	mov	r8, r1
  3462be:	2101      	movs	r1, #1
  3462c0:	468a      	mov	sl, r1
  3462c2:	21b0      	movs	r1, #176
  3462c4:	0049      	lsls	r1, r1, #1
  3462c6:	2200      	movs	r2, #0
  3462c8:	2400      	movs	r4, #0
  3462ca:	4689      	mov	r9, r1
  3462cc:	0092      	lsls	r2, r2, #2
  3462ce:	58d0      	ldr	r0, [r2, r3]
  3462d0:	2800      	cmp	r0, #0
  3462d2:	d00b      	beq.n	3462ec <_ZN7Vehicle13hideOccupantsEv+0x70>
  3462d4:	6903      	ldr	r3, [r0, #16]
  3462d6:	2b00      	cmp	r3, #0
  3462d8:	d008      	beq.n	3462ec <_ZN7Vehicle13hideOccupantsEv+0x70>
  3462da:	4642      	mov	r2, r8
  3462dc:	589b      	ldr	r3, [r3, r2]
  3462de:	4651      	mov	r1, sl
  3462e0:	420b      	tst	r3, r1
  3462e2:	d003      	beq.n	3462ec <_ZN7Vehicle13hideOccupantsEv+0x70>
  3462e4:	6803      	ldr	r3, [r0, #0]
  3462e6:	464a      	mov	r2, r9
  3462e8:	589b      	ldr	r3, [r3, r2]
  3462ea:	4798      	blx	r3
  3462ec:	59eb      	ldr	r3, [r5, r7]
  3462ee:	59a9      	ldr	r1, [r5, r6]
  3462f0:	3401      	adds	r4, #1
  3462f2:	1c22      	adds	r2, r4, #0
  3462f4:	1ac9      	subs	r1, r1, r3
  3462f6:	1089      	asrs	r1, r1, #2
  3462f8:	42a1      	cmp	r1, r4
  3462fa:	d8e7      	bhi.n	3462cc <_ZN7Vehicle13hideOccupantsEv+0x50>
  3462fc:	bc1c      	pop	{r2, r3, r4}
  3462fe:	4690      	mov	r8, r2
  346300:	4699      	mov	r9, r3
  346302:	46a2      	mov	sl, r4
  346304:	bdf0      	pop	{r4, r5, r6, r7, pc}
  346306:	6802      	ldr	r2, [r0, #0]
  346308:	23b0      	movs	r3, #176
  34630a:	005b      	lsls	r3, r3, #1
  34630c:	58d3      	ldr	r3, [r2, r3]
  34630e:	4798      	blx	r3
  346310:	e7c7      	b.n	3462a2 <_ZN7Vehicle13hideOccupantsEv+0x26>
  346312:	46c0      	nop			(mov r8, r8)
  346314:	00000414 	.word	0x00000414
