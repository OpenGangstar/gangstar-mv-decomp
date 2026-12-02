/* _ZN6Player10teleportToEPK11LevelObject
 * Player::teleportTo(LevelObject const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48439
 * Address: 0x00329599  Size: 0x12c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48439
 * Status: analysis listing
 */

00329598 <_ZN6Player10teleportToEPK11LevelObject>:
  329598:	b5f0      	push	{r4, r5, r6, r7, lr}
  32959a:	4657      	mov	r7, sl
  32959c:	4646      	mov	r6, r8
  32959e:	b4c0      	push	{r6, r7}
  3295a0:	4e45      	ldr	r6, [pc, #276]	(3296b8 <_ZN6Player10teleportToEPK11LevelObject+0x120>)
  3295a2:	1d07      	adds	r7, r0, #4
  3295a4:	1c04      	adds	r4, r0, #0
  3295a6:	b08b      	sub	sp, #44
  3295a8:	1c38      	adds	r0, r7, #0
  3295aa:	447e      	add	r6, pc
  3295ac:	1c0d      	adds	r5, r1, #0
  3295ae:	f765 f8cf 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  3295b2:	2800      	cmp	r0, #0
  3295b4:	d138      	bne.n	329628 <_ZN6Player10teleportToEPK11LevelObject+0x90>
  3295b6:	1c20      	adds	r0, r4, #0
  3295b8:	2100      	movs	r1, #0
  3295ba:	f7ff f9db 	bl	328974 <_ZN6Player15ResetPlayerTestEb>
  3295be:	6966      	ldr	r6, [r4, #20]
  3295c0:	239c      	movs	r3, #156
  3295c2:	1c28      	adds	r0, r5, #0
  3295c4:	6832      	ldr	r2, [r6, #0]
  3295c6:	58d3      	ldr	r3, [r2, r3]
  3295c8:	4698      	mov	r8, r3
  3295ca:	682b      	ldr	r3, [r5, #0]
  3295cc:	6e1b      	ldr	r3, [r3, #96]
  3295ce:	4798      	blx	r3
  3295d0:	1c01      	adds	r1, r0, #0
  3295d2:	1c30      	adds	r0, r6, #0
  3295d4:	47c0      	blx	r8
  3295d6:	6863      	ldr	r3, [r4, #4]
  3295d8:	ae07      	add	r6, sp, #28
  3295da:	1c30      	adds	r0, r6, #0
  3295dc:	6edb      	ldr	r3, [r3, #108]
  3295de:	1c29      	adds	r1, r5, #0
  3295e0:	4698      	mov	r8, r3
  3295e2:	682b      	ldr	r3, [r5, #0]
  3295e4:	6ddb      	ldr	r3, [r3, #92]
  3295e6:	4798      	blx	r3
  3295e8:	1c31      	adds	r1, r6, #0
  3295ea:	1c38      	adds	r0, r7, #0
  3295ec:	47c0      	blx	r8
  3295ee:	69e3      	ldr	r3, [r4, #28]
  3295f0:	1c28      	adds	r0, r5, #0
  3295f2:	4698      	mov	r8, r3
  3295f4:	682b      	ldr	r3, [r5, #0]
  3295f6:	6d5b      	ldr	r3, [r3, #84]
  3295f8:	4798      	blx	r3
  3295fa:	682b      	ldr	r3, [r5, #0]
  3295fc:	4682      	mov	sl, r0
  3295fe:	1c28      	adds	r0, r5, #0
  329600:	6d9b      	ldr	r3, [r3, #88]
  329602:	4798      	blx	r3
  329604:	6863      	ldr	r3, [r4, #4]
  329606:	ad04      	add	r5, sp, #16
  329608:	1c06      	adds	r6, r0, #0
  32960a:	1c39      	adds	r1, r7, #0
  32960c:	1c28      	adds	r0, r5, #0
  32960e:	6ddb      	ldr	r3, [r3, #92]
  329610:	4798      	blx	r3
  329612:	4640      	mov	r0, r8
  329614:	4651      	mov	r1, sl
  329616:	1c32      	adds	r2, r6, #0
  329618:	1c2b      	adds	r3, r5, #0
  32961a:	f786 fa83 	bl	2afb24 <_ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE>
  32961e:	b00b      	add	sp, #44
  329620:	bc0c      	pop	{r2, r3}
  329622:	4690      	mov	r8, r2
  329624:	469a      	mov	sl, r3
  329626:	bdf0      	pop	{r4, r5, r6, r7, pc}
  329628:	1c20      	adds	r0, r4, #0
  32962a:	2101      	movs	r1, #1
  32962c:	f7ff ff3e 	bl	3294ac <_ZN6Player11stopDrivingEb>
  329630:	6823      	ldr	r3, [r4, #0]
  329632:	1c20      	adds	r0, r4, #0
  329634:	6c5b      	ldr	r3, [r3, #68]
  329636:	4798      	blx	r3
  329638:	2800      	cmp	r0, #0
  32963a:	d007      	beq.n	32964c <_ZN6Player10teleportToEPK11LevelObject+0xb4>
  32963c:	6823      	ldr	r3, [r4, #0]
  32963e:	1c20      	adds	r0, r4, #0
  329640:	6c5b      	ldr	r3, [r3, #68]
  329642:	4798      	blx	r3
  329644:	6802      	ldr	r2, [r0, #0]
  329646:	23a4      	movs	r3, #164
  329648:	58d3      	ldr	r3, [r2, r3]
  32964a:	4798      	blx	r3
  32964c:	2106      	movs	r1, #6
  32964e:	6862      	ldr	r2, [r4, #4]
  329650:	9100      	str	r1, [sp, #0]
  329652:	217d      	movs	r1, #125
  329654:	9101      	str	r1, [sp, #4]
  329656:	23c4      	movs	r3, #196
  329658:	2100      	movs	r1, #0
  32965a:	9102      	str	r1, [sp, #8]
  32965c:	005b      	lsls	r3, r3, #1
  32965e:	58d3      	ldr	r3, [r2, r3]
  329660:	22fe      	movs	r2, #254
  329662:	0592      	lsls	r2, r2, #22
  329664:	469c      	mov	ip, r3
  329666:	2153      	movs	r1, #83
  329668:	2300      	movs	r3, #0
  32966a:	1c38      	adds	r0, r7, #0
  32966c:	47e0      	blx	ip
  32966e:	f758 fecb 	bl	282408 <_ZN11Application11GetInstanceEv>
  329672:	4b12      	ldr	r3, [pc, #72]	(3296bc <_ZN6Player10teleportToEPK11LevelObject+0x124>)
  329674:	58c3      	ldr	r3, [r0, r3]
  329676:	4698      	mov	r8, r3
  329678:	f7df fb86 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  32967c:	f7dd fb6c 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  329680:	2301      	movs	r3, #1
  329682:	1c01      	adds	r1, r0, #0
  329684:	4059      	eors	r1, r3
  329686:	0609      	lsls	r1, r1, #24
  329688:	0e09      	lsrs	r1, r1, #24
  32968a:	4640      	mov	r0, r8
  32968c:	f797 fe28 	bl	2c12e0 <_ZN15CControlManager11exitVehicleEb>
  329690:	4b0b      	ldr	r3, [pc, #44]	(3296c0 <_ZN6Player10teleportToEPK11LevelObject+0x128>)
  329692:	58f3      	ldr	r3, [r6, r3]
  329694:	681a      	ldr	r2, [r3, #0]
  329696:	239c      	movs	r3, #156
  329698:	58d3      	ldr	r3, [r2, r3]
  32969a:	2b00      	cmp	r3, #0
  32969c:	d000      	beq.n	3296a0 <_ZN6Player10teleportToEPK11LevelObject+0x108>
  32969e:	665f      	str	r7, [r3, #100]
  3296a0:	6823      	ldr	r3, [r4, #0]
  3296a2:	1c20      	adds	r0, r4, #0
  3296a4:	6c9b      	ldr	r3, [r3, #72]
  3296a6:	4798      	blx	r3
  3296a8:	f79b ffb2 	bl	2c5610 <_ZN6Weapon4showEv>
  3296ac:	6823      	ldr	r3, [r4, #0]
  3296ae:	1c20      	adds	r0, r4, #0
  3296b0:	2100      	movs	r1, #0
  3296b2:	6a5b      	ldr	r3, [r3, #36]
  3296b4:	4798      	blx	r3
  3296b6:	e77e      	b.n	3295b6 <_ZN6Player10teleportToEPK11LevelObject+0x1e>
  3296b8:	0034a5da 	.word	0x0034a5da
  3296bc:	000179e4 	.word	0x000179e4
  3296c0:	000034a4 	.word	0x000034a4
