/* _ZN7Vehicle12addPassengerEP9Character
 * Vehicle::addPassenger(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69240
 * Address: 0x0034e05d  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69240
 * Status: analysis listing
 */

0034e05c <_ZN7Vehicle12addPassengerEP9Character>:
  34e05c:	b5f0      	push	{r4, r5, r6, r7, lr}
  34e05e:	4657      	mov	r7, sl
  34e060:	4646      	mov	r6, r8
  34e062:	b4c0      	push	{r6, r7}
  34e064:	4a23      	ldr	r2, [pc, #140]	(34e0f4 <_ZN7Vehicle12addPassengerEP9Character+0x98>)
  34e066:	2383      	movs	r3, #131
  34e068:	00db      	lsls	r3, r3, #3
  34e06a:	5886      	ldr	r6, [r0, r2]
  34e06c:	58c3      	ldr	r3, [r0, r3]
  34e06e:	b083      	sub	sp, #12
  34e070:	1c04      	adds	r4, r0, #0
  34e072:	1c0d      	adds	r5, r1, #0
  34e074:	429e      	cmp	r6, r3
  34e076:	d008      	beq.n	34e08a <_ZN7Vehicle12addPassengerEP9Character+0x2e>
  34e078:	6031      	str	r1, [r6, #0]
  34e07a:	5883      	ldr	r3, [r0, r2]
  34e07c:	3304      	adds	r3, #4
  34e07e:	5083      	str	r3, [r0, r2]
  34e080:	b003      	add	sp, #12
  34e082:	bc0c      	pop	{r2, r3}
  34e084:	4690      	mov	r8, r2
  34e086:	469a      	mov	sl, r3
  34e088:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34e08a:	2382      	movs	r3, #130
  34e08c:	00db      	lsls	r3, r3, #3
  34e08e:	58c1      	ldr	r1, [r0, r3]
  34e090:	2301      	movs	r3, #1
  34e092:	1a71      	subs	r1, r6, r1
  34e094:	1089      	asrs	r1, r1, #2
  34e096:	2900      	cmp	r1, #0
  34e098:	d000      	beq.n	34e09c <_ZN7Vehicle12addPassengerEP9Character+0x40>
  34e09a:	1c0b      	adds	r3, r1, #0
  34e09c:	2283      	movs	r2, #131
  34e09e:	00d2      	lsls	r2, r2, #3
  34e0a0:	1912      	adds	r2, r2, r4
  34e0a2:	1859      	adds	r1, r3, r1
  34e0a4:	1c10      	adds	r0, r2, #0
  34e0a6:	4692      	mov	sl, r2
  34e0a8:	aa01      	add	r2, sp, #4
  34e0aa:	9101      	str	r1, [sp, #4]
  34e0ac:	f7fa fc26 	bl	3488fc <_ZNSaIP9CharacterE8allocateEjRj>
  34e0b0:	2382      	movs	r3, #130
  34e0b2:	00db      	lsls	r3, r3, #3
  34e0b4:	58e1      	ldr	r1, [r4, r3]
  34e0b6:	4680      	mov	r8, r0
  34e0b8:	1a77      	subs	r7, r6, r1
  34e0ba:	1c06      	adds	r6, r0, #0
  34e0bc:	2f00      	cmp	r7, #0
  34e0be:	d003      	beq.n	34e0c8 <_ZN7Vehicle12addPassengerEP9Character+0x6c>
  34e0c0:	1c3a      	adds	r2, r7, #0
  34e0c2:	f730 ea3a 	blx	27e538 <_stack+0x1fe538>
  34e0c6:	19c6      	adds	r6, r0, r7
  34e0c8:	c620      	stmia	r6!, {r5}
  34e0ca:	2783      	movs	r7, #131
  34e0cc:	2582      	movs	r5, #130
  34e0ce:	00ed      	lsls	r5, r5, #3
  34e0d0:	00ff      	lsls	r7, r7, #3
  34e0d2:	5961      	ldr	r1, [r4, r5]
  34e0d4:	59e2      	ldr	r2, [r4, r7]
  34e0d6:	4650      	mov	r0, sl
  34e0d8:	1a52      	subs	r2, r2, r1
  34e0da:	1092      	asrs	r2, r2, #2
  34e0dc:	f7fa fc36 	bl	34894c <_ZNSaIP9CharacterE10deallocateEPS0_j>
  34e0e0:	9b01      	ldr	r3, [sp, #4]
  34e0e2:	4642      	mov	r2, r8
  34e0e4:	5162      	str	r2, [r4, r5]
  34e0e6:	4a03      	ldr	r2, [pc, #12]	(34e0f4 <_ZN7Vehicle12addPassengerEP9Character+0x98>)
  34e0e8:	009b      	lsls	r3, r3, #2
  34e0ea:	4443      	add	r3, r8
  34e0ec:	50a6      	str	r6, [r4, r2]
  34e0ee:	51e3      	str	r3, [r4, r7]
  34e0f0:	e7c6      	b.n	34e080 <_ZN7Vehicle12addPassengerEP9Character+0x24>
  34e0f2:	46c0      	nop			(mov r8, r8)
  34e0f4:	00000414 	.word	0x00000414
