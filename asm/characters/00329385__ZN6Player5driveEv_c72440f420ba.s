/* _ZN6Player5driveEv
 * Player::drive()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65802
 * Address: 0x00329385  Size: 0xd8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65802
 * Status: analysis listing
 */

00329384 <_ZN6Player5driveEv>:
  329384:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  329386:	4657      	mov	r7, sl
  329388:	4646      	mov	r6, r8
  32938a:	b4c0      	push	{r6, r7}
  32938c:	1d06      	adds	r6, r0, #4
  32938e:	1c04      	adds	r4, r0, #0
  329390:	1c30      	adds	r0, r6, #0
  329392:	f7e7 fc1f 	bl	310bd4 <_ZN9Character5driveEv>
  329396:	6863      	ldr	r3, [r4, #4]
  329398:	1c30      	adds	r0, r6, #0
  32939a:	2100      	movs	r1, #0
  32939c:	6adb      	ldr	r3, [r3, #44]
  32939e:	4798      	blx	r3
  3293a0:	4d29      	ldr	r5, [pc, #164]	(329448 <_ZN6Player5driveEv+0xc4>)
  3293a2:	23e2      	movs	r3, #226
  3293a4:	00db      	lsls	r3, r3, #3
  3293a6:	2200      	movs	r2, #0
  3293a8:	50e2      	str	r2, [r4, r3]
  3293aa:	1c30      	adds	r0, r6, #0
  3293ac:	447d      	add	r5, pc
  3293ae:	f7e3 f85f 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  3293b2:	2800      	cmp	r0, #0
  3293b4:	d108      	bne.n	3293c8 <_ZN6Player5driveEv+0x44>
  3293b6:	1c20      	adds	r0, r4, #0
  3293b8:	2101      	movs	r1, #1
  3293ba:	2200      	movs	r2, #0
  3293bc:	f7ff f8e0 	bl	328580 <_ZN6Player12switchWeaponEib>
  3293c0:	bc0c      	pop	{r2, r3}
  3293c2:	4690      	mov	r8, r2
  3293c4:	469a      	mov	sl, r3
  3293c6:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3293c8:	f759 f81e 	bl	282408 <_ZN11Application11GetInstanceEv>
  3293cc:	4b1f      	ldr	r3, [pc, #124]	(32944c <_ZN6Player5driveEv+0xc8>)
  3293ce:	58c7      	ldr	r7, [r0, r3]
  3293d0:	4b1f      	ldr	r3, [pc, #124]	(329450 <_ZN6Player5driveEv+0xcc>)
  3293d2:	58e3      	ldr	r3, [r4, r3]
  3293d4:	469a      	mov	sl, r3
  3293d6:	f7df fcd7 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  3293da:	f7dd fcbd 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  3293de:	2301      	movs	r3, #1
  3293e0:	4043      	eors	r3, r0
  3293e2:	1c38      	adds	r0, r7, #0
  3293e4:	4f1b      	ldr	r7, [pc, #108]	(329454 <_ZN6Player5driveEv+0xd0>)
  3293e6:	2101      	movs	r1, #1
  3293e8:	061b      	lsls	r3, r3, #24
  3293ea:	0e1b      	lsrs	r3, r3, #24
  3293ec:	4652      	mov	r2, sl
  3293ee:	4688      	mov	r8, r1
  3293f0:	1c31      	adds	r1, r6, #0
  3293f2:	f797 ff93 	bl	2c131c <_ZN15CControlManager12enterVehicleEP9CharacterP7Vehicleb>
  3293f6:	59eb      	ldr	r3, [r5, r7]
  3293f8:	1c20      	adds	r0, r4, #0
  3293fa:	681e      	ldr	r6, [r3, #0]
  3293fc:	6823      	ldr	r3, [r4, #0]
  3293fe:	6c5b      	ldr	r3, [r3, #68]
  329400:	4798      	blx	r3
  329402:	4b15      	ldr	r3, [pc, #84]	(329458 <_ZN6Player5driveEv+0xd4>)
  329404:	58eb      	ldr	r3, [r5, r3]
  329406:	781b      	ldrb	r3, [r3, #0]
  329408:	2b00      	cmp	r3, #0
  32940a:	d113      	bne.n	329434 <_ZN6Player5driveEv+0xb0>
  32940c:	6f71      	ldr	r1, [r6, #116]
  32940e:	2260      	movs	r2, #96
  329410:	548b      	strb	r3, [r1, r2]
  329412:	6fb3      	ldr	r3, [r6, #120]
  329414:	4641      	mov	r1, r8
  329416:	6f5a      	ldr	r2, [r3, #116]
  329418:	430a      	orrs	r2, r1
  32941a:	675a      	str	r2, [r3, #116]
  32941c:	59eb      	ldr	r3, [r5, r7]
  32941e:	1c20      	adds	r0, r4, #0
  329420:	681d      	ldr	r5, [r3, #0]
  329422:	6823      	ldr	r3, [r4, #0]
  329424:	6c5b      	ldr	r3, [r3, #68]
  329426:	4798      	blx	r3
  329428:	239c      	movs	r3, #156
  32942a:	58eb      	ldr	r3, [r5, r3]
  32942c:	2b00      	cmp	r3, #0
  32942e:	d0c2      	beq.n	3293b6 <_ZN6Player5driveEv+0x32>
  329430:	6658      	str	r0, [r3, #100]
  329432:	e7c0      	b.n	3293b6 <_ZN6Player5driveEv+0x32>
  329434:	6f72      	ldr	r2, [r6, #116]
  329436:	2360      	movs	r3, #96
  329438:	4641      	mov	r1, r8
  32943a:	54d1      	strb	r1, [r2, r3]
  32943c:	6fb3      	ldr	r3, [r6, #120]
  32943e:	4641      	mov	r1, r8
  329440:	6f5a      	ldr	r2, [r3, #116]
  329442:	438a      	bics	r2, r1
  329444:	675a      	str	r2, [r3, #116]
  329446:	e7e9      	b.n	32941c <_ZN6Player5driveEv+0x98>
  329448:	0034a7d8 	.word	0x0034a7d8
  32944c:	000179e4 	.word	0x000179e4
  329450:	0000055c 	.word	0x0000055c
  329454:	000034a4 	.word	0x000034a4
  329458:	000004dc 	.word	0x000004dc
