/* _ZN21ManagedBroadPhasePair16isIntersecting2DEv
 * ManagedBroadPhasePair::isIntersecting2D()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47780
 * Address: 0x002a32d5  Size: 0x5e
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ManagedBroadPhasePair; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47780
 * Status: analysis listing
 */

002a32d4 <_ZN21ManagedBroadPhasePair16isIntersecting2DEv>:
  2a32d4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2a32d6:	4657      	mov	r7, sl
  2a32d8:	4646      	mov	r6, r8
  2a32da:	b4c0      	push	{r6, r7}
  2a32dc:	1c03      	adds	r3, r0, #0
  2a32de:	699a      	ldr	r2, [r3, #24]
  2a32e0:	6880      	ldr	r0, [r0, #8]
  2a32e2:	6ad9      	ldr	r1, [r3, #44]
  2a32e4:	4690      	mov	r8, r2
  2a32e6:	6a5a      	ldr	r2, [r3, #36]
  2a32e8:	68dd      	ldr	r5, [r3, #12]
  2a32ea:	695e      	ldr	r6, [r3, #20]
  2a32ec:	6a1f      	ldr	r7, [r3, #32]
  2a32ee:	4692      	mov	sl, r2
  2a32f0:	6b1c      	ldr	r4, [r3, #48]
  2a32f2:	f7db ed6c 	blx	27edcc <_stack+0x1fedcc>
  2a32f6:	2800      	cmp	r0, #0
  2a32f8:	d005      	beq.n	2a3306 <_ZN21ManagedBroadPhasePair16isIntersecting2DEv+0x32>
  2a32fa:	1c28      	adds	r0, r5, #0
  2a32fc:	1c21      	adds	r1, r4, #0
  2a32fe:	f7db ed66 	blx	27edcc <_stack+0x1fedcc>
  2a3302:	2800      	cmp	r0, #0
  2a3304:	d104      	bne.n	2a3310 <_ZN21ManagedBroadPhasePair16isIntersecting2DEv+0x3c>
  2a3306:	2000      	movs	r0, #0
  2a3308:	bc0c      	pop	{r2, r3}
  2a330a:	4690      	mov	r8, r2
  2a330c:	469a      	mov	sl, r3
  2a330e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2a3310:	1c30      	adds	r0, r6, #0
  2a3312:	1c39      	adds	r1, r7, #0
  2a3314:	f7db eb32 	blx	27e97c <_stack+0x1fe97c>
  2a3318:	2800      	cmp	r0, #0
  2a331a:	d0f4      	beq.n	2a3306 <_ZN21ManagedBroadPhasePair16isIntersecting2DEv+0x32>
  2a331c:	4640      	mov	r0, r8
  2a331e:	4651      	mov	r1, sl
  2a3320:	2400      	movs	r4, #0
  2a3322:	f7db eb2c 	blx	27e97c <_stack+0x1fe97c>
  2a3326:	2800      	cmp	r0, #0
  2a3328:	d000      	beq.n	2a332c <_ZN21ManagedBroadPhasePair16isIntersecting2DEv+0x58>
  2a332a:	2401      	movs	r4, #1
  2a332c:	0624      	lsls	r4, r4, #24
  2a332e:	0e20      	lsrs	r0, r4, #24
  2a3330:	e7ea      	b.n	2a3308 <_ZN21ManagedBroadPhasePair16isIntersecting2DEv+0x34>
