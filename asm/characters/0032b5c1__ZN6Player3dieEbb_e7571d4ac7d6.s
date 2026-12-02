/* _ZN6Player3dieEbb
 * Player::die(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55362
 * Address: 0x0032b5c1  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55362
 * Status: analysis listing
 */

0032b5c0 <_ZN6Player3dieEbb>:
  32b5c0:	b5f0      	push	{r4, r5, r6, r7, lr}
  32b5c2:	4d1f      	ldr	r5, [pc, #124]	(32b640 <_ZN6Player3dieEbb+0x80>)
  32b5c4:	4b1f      	ldr	r3, [pc, #124]	(32b644 <_ZN6Player3dieEbb+0x84>)
  32b5c6:	b083      	sub	sp, #12
  32b5c8:	447d      	add	r5, pc
  32b5ca:	58eb      	ldr	r3, [r5, r3]
  32b5cc:	1c04      	adds	r4, r0, #0
  32b5ce:	1c17      	adds	r7, r2, #0
  32b5d0:	681b      	ldr	r3, [r3, #0]
  32b5d2:	1c0e      	adds	r6, r1, #0
  32b5d4:	9301      	str	r3, [sp, #4]
  32b5d6:	4b1c      	ldr	r3, [pc, #112]	(32b648 <_ZN6Player3dieEbb+0x88>)
  32b5d8:	58eb      	ldr	r3, [r5, r3]
  32b5da:	6818      	ldr	r0, [r3, #0]
  32b5dc:	2390      	movs	r3, #144
  32b5de:	6802      	ldr	r2, [r0, #0]
  32b5e0:	58d3      	ldr	r3, [r2, r3]
  32b5e2:	4798      	blx	r3
  32b5e4:	2104      	movs	r1, #4
  32b5e6:	1c02      	adds	r2, r0, #0
  32b5e8:	9801      	ldr	r0, [sp, #4]
  32b5ea:	f79c fd1f 	bl	2c802c <_ZN13WeaponManager10lockWeaponEiR11WeaponInfos>
  32b5ee:	6823      	ldr	r3, [r4, #0]
  32b5f0:	1c20      	adds	r0, r4, #0
  32b5f2:	6a1b      	ldr	r3, [r3, #32]
  32b5f4:	4798      	blx	r3
  32b5f6:	6823      	ldr	r3, [r4, #0]
  32b5f8:	1c20      	adds	r0, r4, #0
  32b5fa:	699b      	ldr	r3, [r3, #24]
  32b5fc:	4798      	blx	r3
  32b5fe:	6823      	ldr	r3, [r4, #0]
  32b600:	1c20      	adds	r0, r4, #0
  32b602:	695b      	ldr	r3, [r3, #20]
  32b604:	4798      	blx	r3
  32b606:	2800      	cmp	r0, #0
  32b608:	d111      	bne.n	32b62e <_ZN6Player3dieEbb+0x6e>
  32b60a:	3404      	adds	r4, #4
  32b60c:	1c20      	adds	r0, r4, #0
  32b60e:	1c31      	adds	r1, r6, #0
  32b610:	1c3a      	adds	r2, r7, #0
  32b612:	f7ee f83d 	bl	319690 <_ZN9Character3dieEbb>
  32b616:	1c20      	adds	r0, r4, #0
  32b618:	f7e0 ff2a 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  32b61c:	2800      	cmp	r0, #0
  32b61e:	d004      	beq.n	32b62a <_ZN6Player3dieEbb+0x6a>
  32b620:	4b0a      	ldr	r3, [pc, #40]	(32b64c <_ZN6Player3dieEbb+0x8c>)
  32b622:	58eb      	ldr	r3, [r5, r3]
  32b624:	6818      	ldr	r0, [r3, #0]
  32b626:	f78a f865 	bl	2b56f4 <_ZN11CHudManager4hideEv>
  32b62a:	b003      	add	sp, #12
  32b62c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32b62e:	f756 feeb 	bl	282408 <_ZN11Application11GetInstanceEv>
  32b632:	4b07      	ldr	r3, [pc, #28]	(32b650 <_ZN6Player3dieEbb+0x90>)
  32b634:	2101      	movs	r1, #1
  32b636:	2200      	movs	r2, #0
  32b638:	58c0      	ldr	r0, [r0, r3]
  32b63a:	f795 fe1b 	bl	2c1274 <_ZN15CControlManager11exitSnipingEbb>
  32b63e:	e7e4      	b.n	32b60a <_ZN6Player3dieEbb+0x4a>
  32b640:	003485bc 	.word	0x003485bc
  32b644:	00001224 	.word	0x00001224
  32b648:	00002844 	.word	0x00002844
  32b64c:	000034a4 	.word	0x000034a4
  32b650:	000179e4 	.word	0x000179e4
