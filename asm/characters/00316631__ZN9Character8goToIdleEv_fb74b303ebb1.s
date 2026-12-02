/* _ZN9Character8goToIdleEv
 * Character::goToIdle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51169
 * Address: 0x00316631  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51169
 * Status: analysis listing
 */

00316630 <_ZN9Character8goToIdleEv>:
  316630:	b530      	push	{r4, r5, lr}
  316632:	b085      	sub	sp, #20
  316634:	1c04      	adds	r4, r0, #0
  316636:	f778 f88b 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  31663a:	2800      	cmp	r0, #0
  31663c:	d001      	beq.n	316642 <_ZN9Character8goToIdleEv+0x12>
  31663e:	b005      	add	sp, #20
  316640:	bd30      	pop	{r4, r5, pc}
  316642:	1c20      	adds	r0, r4, #0
  316644:	302c      	adds	r0, #44
  316646:	2153      	movs	r1, #83
  316648:	f01e ffe6 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  31664c:	2800      	cmp	r0, #0
  31664e:	d1f6      	bne.n	31663e <_ZN9Character8goToIdleEv+0xe>
  316650:	6822      	ldr	r2, [r4, #0]
  316652:	2106      	movs	r1, #6
  316654:	9100      	str	r1, [sp, #0]
  316656:	23c4      	movs	r3, #196
  316658:	217d      	movs	r1, #125
  31665a:	9101      	str	r1, [sp, #4]
  31665c:	9002      	str	r0, [sp, #8]
  31665e:	005b      	lsls	r3, r3, #1
  316660:	58d5      	ldr	r5, [r2, r3]
  316662:	22fe      	movs	r2, #254
  316664:	1c20      	adds	r0, r4, #0
  316666:	2153      	movs	r1, #83
  316668:	0592      	lsls	r2, r2, #22
  31666a:	2300      	movs	r3, #0
  31666c:	47a8      	blx	r5
  31666e:	e7e6      	b.n	31663e <_ZN9Character8goToIdleEv+0xe>
