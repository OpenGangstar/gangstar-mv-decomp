/* _ZN9Character16moveOutOfVehicleEb
 * Character::moveOutOfVehicle(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71757
 * Address: 0x00316671  Size: 0xb8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71757
 * Status: analysis listing
 */

00316670 <_ZN9Character16moveOutOfVehicleEb>:
  316670:	b570      	push	{r4, r5, r6, lr}
  316672:	23ce      	movs	r3, #206
  316674:	00db      	lsls	r3, r3, #3
  316676:	58c3      	ldr	r3, [r0, r3]
  316678:	1c04      	adds	r4, r0, #0
  31667a:	2b02      	cmp	r3, #2
  31667c:	d039      	beq.n	3166f2 <_ZN9Character16moveOutOfVehicleEb+0x82>
  31667e:	6802      	ldr	r2, [r0, #0]
  316680:	2386      	movs	r3, #134
  316682:	005b      	lsls	r3, r3, #1
  316684:	58d3      	ldr	r3, [r2, r3]
  316686:	4798      	blx	r3
  316688:	23a8      	movs	r3, #168
  31668a:	005b      	lsls	r3, r3, #1
  31668c:	58c1      	ldr	r1, [r0, r3]
  31668e:	6922      	ldr	r2, [r4, #16]
  316690:	1c20      	adds	r0, r4, #0
  316692:	f7ff f90d 	bl	3158b0 <_ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeES3_>
  316696:	4b22      	ldr	r3, [pc, #136]	(316720 <_ZN9Character16moveOutOfVehicleEb+0xb0>)
  316698:	58e3      	ldr	r3, [r4, r3]
  31669a:	019a      	lsls	r2, r3, #6
  31669c:	d430      	bmi.n	316700 <_ZN9Character16moveOutOfVehicleEb+0x90>
  31669e:	6822      	ldr	r2, [r4, #0]
  3166a0:	2386      	movs	r3, #134
  3166a2:	005b      	lsls	r3, r3, #1
  3166a4:	58d3      	ldr	r3, [r2, r3]
  3166a6:	1c20      	adds	r0, r4, #0
  3166a8:	4798      	blx	r3
  3166aa:	2100      	movs	r1, #0
  3166ac:	f02f fff4 	bl	346698 <_ZN7Vehicle9setDriverEP9Character>
  3166b0:	6822      	ldr	r2, [r4, #0]
  3166b2:	2384      	movs	r3, #132
  3166b4:	005b      	lsls	r3, r3, #1
  3166b6:	58d3      	ldr	r3, [r2, r3]
  3166b8:	1c20      	adds	r0, r4, #0
  3166ba:	2100      	movs	r1, #0
  3166bc:	4798      	blx	r3
  3166be:	6822      	ldr	r2, [r4, #0]
  3166c0:	23ae      	movs	r3, #174
  3166c2:	005b      	lsls	r3, r3, #1
  3166c4:	58d3      	ldr	r3, [r2, r3]
  3166c6:	2101      	movs	r1, #1
  3166c8:	1c20      	adds	r0, r4, #0
  3166ca:	4798      	blx	r3
  3166cc:	1c20      	adds	r0, r4, #0
  3166ce:	f7fe fda9 	bl	315224 <_ZN9Character15reparentToWorldEv>
  3166d2:	1c20      	adds	r0, r4, #0
  3166d4:	f7ff ffac 	bl	316630 <_ZN9Character8goToIdleEv>
  3166d8:	238c      	movs	r3, #140
  3166da:	00db      	lsls	r3, r3, #3
  3166dc:	2200      	movs	r2, #0
  3166de:	50e2      	str	r2, [r4, r3]
  3166e0:	4b0f      	ldr	r3, [pc, #60]	(316720 <_ZN9Character16moveOutOfVehicleEb+0xb0>)
  3166e2:	4a10      	ldr	r2, [pc, #64]	(316724 <_ZN9Character16moveOutOfVehicleEb+0xb4>)
  3166e4:	1c20      	adds	r0, r4, #0
  3166e6:	58e1      	ldr	r1, [r4, r3]
  3166e8:	400a      	ands	r2, r1
  3166ea:	50e2      	str	r2, [r4, r3]
  3166ec:	f7fa f9ea 	bl	310ac4 <_ZN9Character15resetCollisionsEv>
  3166f0:	bd70      	pop	{r4, r5, r6, pc}
  3166f2:	6802      	ldr	r2, [r0, #0]
  3166f4:	2386      	movs	r3, #134
  3166f6:	005b      	lsls	r3, r3, #1
  3166f8:	58d3      	ldr	r3, [r2, r3]
  3166fa:	4798      	blx	r3
  3166fc:	23aa      	movs	r3, #170
  3166fe:	e7c4      	b.n	31668a <_ZN9Character16moveOutOfVehicleEb+0x1a>
  316700:	6823      	ldr	r3, [r4, #0]
  316702:	2586      	movs	r5, #134
  316704:	006d      	lsls	r5, r5, #1
  316706:	595b      	ldr	r3, [r3, r5]
  316708:	1c20      	adds	r0, r4, #0
  31670a:	4798      	blx	r3
  31670c:	2800      	cmp	r0, #0
  31670e:	d0c6      	beq.n	31669e <_ZN9Character16moveOutOfVehicleEb+0x2e>
  316710:	6823      	ldr	r3, [r4, #0]
  316712:	1c20      	adds	r0, r4, #0
  316714:	595b      	ldr	r3, [r3, r5]
  316716:	4798      	blx	r3
  316718:	1c21      	adds	r1, r4, #0
  31671a:	f02f f9fb 	bl	345b14 <_ZN7Vehicle15removePassengerEP9Character>
  31671e:	e7c7      	b.n	3166b0 <_ZN9Character16moveOutOfVehicleEb+0x40>
  316720:	00000584 	.word	0x00000584
  316724:	fffeffff 	.word	0xfffeffff
