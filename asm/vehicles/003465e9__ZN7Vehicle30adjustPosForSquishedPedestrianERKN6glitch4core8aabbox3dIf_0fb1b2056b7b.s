/* _ZN7Vehicle30adjustPosForSquishedPedestrianERKN6glitch4core8aabbox3dIfEE
 * Vehicle::adjustPosForSquishedPedestrian(glitch::core::aabbox3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61851
 * Address: 0x003465e9  Size: 0xb0
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61851
 * Status: analysis listing
 */

003465e8 <_ZN7Vehicle30adjustPosForSquishedPedestrianERKN6glitch4core8aabbox3dIfEE>:
  3465e8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3465ea:	465f      	mov	r7, fp
  3465ec:	4656      	mov	r6, sl
  3465ee:	464d      	mov	r5, r9
  3465f0:	4644      	mov	r4, r8
  3465f2:	b4f0      	push	{r4, r5, r6, r7}
  3465f4:	2384      	movs	r3, #132
  3465f6:	58c3      	ldr	r3, [r0, r3]
  3465f8:	b083      	sub	sp, #12
  3465fa:	1c06      	adds	r6, r0, #0
  3465fc:	468b      	mov	fp, r1
  3465fe:	2b00      	cmp	r3, #0
  346600:	dd43      	ble.n	34668a <_ZN7Vehicle30adjustPosForSquishedPedestrianERKN6glitch4core8aabbox3dIfEE+0xa2>
  346602:	2288      	movs	r2, #136
  346604:	2384      	movs	r3, #132
  346606:	2500      	movs	r5, #0
  346608:	2400      	movs	r4, #0
  34660a:	4692      	mov	sl, r2
  34660c:	4699      	mov	r9, r3
  34660e:	4652      	mov	r2, sl
  346610:	58b3      	ldr	r3, [r6, r2]
  346612:	195b      	adds	r3, r3, r5
  346614:	68df      	ldr	r7, [r3, #12]
  346616:	4698      	mov	r8, r3
  346618:	465b      	mov	r3, fp
  34661a:	1c38      	adds	r0, r7, #0
  34661c:	6819      	ldr	r1, [r3, #0]
  34661e:	f738 e9ae 	blx	27e97c <_stack+0x1fe97c>
  346622:	2800      	cmp	r0, #0
  346624:	d02b      	beq.n	34667e <_ZN7Vehicle30adjustPosForSquishedPedestrianERKN6glitch4core8aabbox3dIfEE+0x96>
  346626:	465a      	mov	r2, fp
  346628:	1c38      	adds	r0, r7, #0
  34662a:	68d1      	ldr	r1, [r2, #12]
  34662c:	f738 ebce 	blx	27edcc <_stack+0x1fedcc>
  346630:	2800      	cmp	r0, #0
  346632:	d024      	beq.n	34667e <_ZN7Vehicle30adjustPosForSquishedPedestrianERKN6glitch4core8aabbox3dIfEE+0x96>
  346634:	4643      	mov	r3, r8
  346636:	691f      	ldr	r7, [r3, #16]
  346638:	465a      	mov	r2, fp
  34663a:	6851      	ldr	r1, [r2, #4]
  34663c:	1c38      	adds	r0, r7, #0
  34663e:	f738 e99e 	blx	27e97c <_stack+0x1fe97c>
  346642:	2800      	cmp	r0, #0
  346644:	d01b      	beq.n	34667e <_ZN7Vehicle30adjustPosForSquishedPedestrianERKN6glitch4core8aabbox3dIfEE+0x96>
  346646:	465b      	mov	r3, fp
  346648:	1c38      	adds	r0, r7, #0
  34664a:	6919      	ldr	r1, [r3, #16]
  34664c:	f738 ebbe 	blx	27edcc <_stack+0x1fedcc>
  346650:	2800      	cmp	r0, #0
  346652:	d014      	beq.n	34667e <_ZN7Vehicle30adjustPosForSquishedPedestrianERKN6glitch4core8aabbox3dIfEE+0x96>
  346654:	4642      	mov	r2, r8
  346656:	6957      	ldr	r7, [r2, #20]
  346658:	465b      	mov	r3, fp
  34665a:	6899      	ldr	r1, [r3, #8]
  34665c:	1c38      	adds	r0, r7, #0
  34665e:	f738 e98e 	blx	27e97c <_stack+0x1fe97c>
  346662:	2800      	cmp	r0, #0
  346664:	d00b      	beq.n	34667e <_ZN7Vehicle30adjustPosForSquishedPedestrianERKN6glitch4core8aabbox3dIfEE+0x96>
  346666:	465a      	mov	r2, fp
  346668:	6952      	ldr	r2, [r2, #20]
  34666a:	1c38      	adds	r0, r7, #0
  34666c:	1c11      	adds	r1, r2, #0
  34666e:	9201      	str	r2, [sp, #4]
  346670:	f738 ebac 	blx	27edcc <_stack+0x1fedcc>
  346674:	2800      	cmp	r0, #0
  346676:	d002      	beq.n	34667e <_ZN7Vehicle30adjustPosForSquishedPedestrianERKN6glitch4core8aabbox3dIfEE+0x96>
  346678:	9a01      	ldr	r2, [sp, #4]
  34667a:	4643      	mov	r3, r8
  34667c:	625a      	str	r2, [r3, #36]
  34667e:	464a      	mov	r2, r9
  346680:	58b3      	ldr	r3, [r6, r2]
  346682:	3401      	adds	r4, #1
  346684:	3548      	adds	r5, #72
  346686:	42a3      	cmp	r3, r4
  346688:	dcc1      	bgt.n	34660e <_ZN7Vehicle30adjustPosForSquishedPedestrianERKN6glitch4core8aabbox3dIfEE+0x26>
  34668a:	b003      	add	sp, #12
  34668c:	bc3c      	pop	{r2, r3, r4, r5}
  34668e:	4690      	mov	r8, r2
  346690:	4699      	mov	r9, r3
  346692:	46a2      	mov	sl, r4
  346694:	46ab      	mov	fp, r5
  346696:	bdf0      	pop	{r4, r5, r6, r7, pc}
