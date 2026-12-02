/* _ZN4Moto18respondToCollisionERKN6glitch4core8vector3dIfEEf
 * Moto::respondToCollision(glitch::core::vector3d<float> const&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57745
 * Address: 0x003413a1  Size: 0x10c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57745
 * Status: analysis listing
 */

003413a0 <_ZN4Moto18respondToCollisionERKN6glitch4core8vector3dIfEEf>:
  3413a0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3413a2:	4657      	mov	r7, sl
  3413a4:	4646      	mov	r6, r8
  3413a6:	b4c0      	push	{r6, r7}
  3413a8:	6803      	ldr	r3, [r0, #0]
  3413aa:	b085      	sub	sp, #20
  3413ac:	af01      	add	r7, sp, #4
  3413ae:	1c04      	adds	r4, r0, #0
  3413b0:	6e9b      	ldr	r3, [r3, #104]
  3413b2:	1c0d      	adds	r5, r1, #0
  3413b4:	1c38      	adds	r0, r7, #0
  3413b6:	1c21      	adds	r1, r4, #0
  3413b8:	4690      	mov	r8, r2
  3413ba:	4798      	blx	r3
  3413bc:	20fe      	movs	r0, #254
  3413be:	4641      	mov	r1, r8
  3413c0:	0580      	lsls	r0, r0, #22
  3413c2:	f73d ee78 	blx	27f0b4 <_stack+0x1ff0b4>
  3413c6:	6829      	ldr	r1, [r5, #0]
  3413c8:	1c06      	adds	r6, r0, #0
  3413ca:	f73d eee0 	blx	27f18c <_stack+0x1ff18c>
  3413ce:	9901      	ldr	r1, [sp, #4]
  3413d0:	f73d eedc 	blx	27f18c <_stack+0x1ff18c>
  3413d4:	6869      	ldr	r1, [r5, #4]
  3413d6:	4682      	mov	sl, r0
  3413d8:	1c30      	adds	r0, r6, #0
  3413da:	f73d eed8 	blx	27f18c <_stack+0x1ff18c>
  3413de:	6879      	ldr	r1, [r7, #4]
  3413e0:	f73d eed4 	blx	27f18c <_stack+0x1ff18c>
  3413e4:	1c01      	adds	r1, r0, #0
  3413e6:	4650      	mov	r0, sl
  3413e8:	f73d edf8 	blx	27efdc <_stack+0x1fefdc>
  3413ec:	68a9      	ldr	r1, [r5, #8]
  3413ee:	4682      	mov	sl, r0
  3413f0:	1c30      	adds	r0, r6, #0
  3413f2:	f73d eecc 	blx	27f18c <_stack+0x1ff18c>
  3413f6:	68b9      	ldr	r1, [r7, #8]
  3413f8:	f73d eec8 	blx	27f18c <_stack+0x1ff18c>
  3413fc:	1c01      	adds	r1, r0, #0
  3413fe:	4650      	mov	r0, sl
  341400:	f73d edec 	blx	27efdc <_stack+0x1fefdc>
  341404:	2388      	movs	r3, #136
  341406:	58e6      	ldr	r6, [r4, r3]
  341408:	4641      	mov	r1, r8
  34140a:	1c07      	adds	r7, r0, #0
  34140c:	6b32      	ldr	r2, [r6, #48]
  34140e:	4692      	mov	sl, r2
  341410:	2280      	movs	r2, #128
  341412:	0612      	lsls	r2, r2, #24
  341414:	1880      	adds	r0, r0, r2
  341416:	f73d eeba 	blx	27f18c <_stack+0x1ff18c>
  34141a:	4922      	ldr	r1, [pc, #136]	(3414a4 <_ZN4Moto18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x104>)
  34141c:	f73d eeb6 	blx	27f18c <_stack+0x1ff18c>
  341420:	2100      	movs	r1, #0
  341422:	1c05      	adds	r5, r0, #0
  341424:	f73d ebdc 	blx	27ebe0 <_stack+0x1febe0>
  341428:	2800      	cmp	r0, #0
  34142a:	d02a      	beq.n	341482 <_ZN4Moto18respondToCollisionERKN6glitch4core8vector3dIfEEf+0xe2>
  34142c:	2500      	movs	r5, #0
  34142e:	1c29      	adds	r1, r5, #0
  341430:	4650      	mov	r0, sl
  341432:	f73d edd4 	blx	27efdc <_stack+0x1fefdc>
  341436:	2388      	movs	r3, #136
  341438:	6330      	str	r0, [r6, #48]
  34143a:	58e5      	ldr	r5, [r4, r3]
  34143c:	1c39      	adds	r1, r7, #0
  34143e:	4640      	mov	r0, r8
  341440:	3548      	adds	r5, #72
  341442:	6b2b      	ldr	r3, [r5, #48]
  341444:	469a      	mov	sl, r3
  341446:	f73d eea2 	blx	27f18c <_stack+0x1ff18c>
  34144a:	4916      	ldr	r1, [pc, #88]	(3414a4 <_ZN4Moto18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x104>)
  34144c:	f73d ee9e 	blx	27f18c <_stack+0x1ff18c>
  341450:	2100      	movs	r1, #0
  341452:	1c06      	adds	r6, r0, #0
  341454:	f73d ebc4 	blx	27ebe0 <_stack+0x1febe0>
  341458:	2800      	cmp	r0, #0
  34145a:	d01a      	beq.n	341492 <_ZN4Moto18respondToCollisionERKN6glitch4core8vector3dIfEEf+0xf2>
  34145c:	2600      	movs	r6, #0
  34145e:	1c31      	adds	r1, r6, #0
  341460:	4650      	mov	r0, sl
  341462:	f73d edbc 	blx	27efdc <_stack+0x1fefdc>
  341466:	2288      	movs	r2, #136
  341468:	6328      	str	r0, [r5, #48]
  34146a:	58a0      	ldr	r0, [r4, r2]
  34146c:	2300      	movs	r3, #0
  34146e:	2134      	movs	r1, #52
  341470:	5443      	strb	r3, [r0, r1]
  341472:	58a1      	ldr	r1, [r4, r2]
  341474:	b005      	add	sp, #20
  341476:	227c      	movs	r2, #124
  341478:	548b      	strb	r3, [r1, r2]
  34147a:	bc0c      	pop	{r2, r3}
  34147c:	4690      	mov	r8, r2
  34147e:	469a      	mov	sl, r3
  341480:	bdf0      	pop	{r4, r5, r6, r7, pc}
  341482:	1c28      	adds	r0, r5, #0
  341484:	4908      	ldr	r1, [pc, #32]	(3414a8 <_ZN4Moto18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x108>)
  341486:	f73d ebac 	blx	27ebe0 <_stack+0x1febe0>
  34148a:	2800      	cmp	r0, #0
  34148c:	d1cf      	bne.n	34142e <_ZN4Moto18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x8e>
  34148e:	4d06      	ldr	r5, [pc, #24]	(3414a8 <_ZN4Moto18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x108>)
  341490:	e7cd      	b.n	34142e <_ZN4Moto18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x8e>
  341492:	1c30      	adds	r0, r6, #0
  341494:	4904      	ldr	r1, [pc, #16]	(3414a8 <_ZN4Moto18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x108>)
  341496:	f73d eba4 	blx	27ebe0 <_stack+0x1febe0>
  34149a:	2800      	cmp	r0, #0
  34149c:	d1df      	bne.n	34145e <_ZN4Moto18respondToCollisionERKN6glitch4core8vector3dIfEEf+0xbe>
  34149e:	4e02      	ldr	r6, [pc, #8]	(3414a8 <_ZN4Moto18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x108>)
  3414a0:	e7dd      	b.n	34145e <_ZN4Moto18respondToCollisionERKN6glitch4core8vector3dIfEEf+0xbe>
  3414a2:	46c0      	nop			(mov r8, r8)
  3414a4:	41700000 	.word	0x41700000
  3414a8:	43fa0000 	.word	0x43fa0000
