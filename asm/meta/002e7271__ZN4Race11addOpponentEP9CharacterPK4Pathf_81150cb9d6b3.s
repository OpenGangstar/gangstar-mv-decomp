/* _ZN4Race11addOpponentEP9CharacterPK4Pathf
 * Race::addOpponent(Character*, Path const*, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48606
 * Address: 0x002e7271  Size: 0xa0
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Race
 * Source file candidate: Race.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48606
 * Status: analysis listing
 */

002e7270 <_ZN4Race11addOpponentEP9CharacterPK4Pathf>:
  2e7270:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2e7272:	4657      	mov	r7, sl
  2e7274:	4646      	mov	r6, r8
  2e7276:	b4c0      	push	{r6, r7}
  2e7278:	1c06      	adds	r6, r0, #0
  2e727a:	1c0c      	adds	r4, r1, #0
  2e727c:	4692      	mov	sl, r2
  2e727e:	4698      	mov	r8, r3
  2e7280:	2000      	movs	r0, #0
  2e7282:	2900      	cmp	r1, #0
  2e7284:	d03b      	beq.n	2e72fe <_ZN4Race11addOpponentEP9CharacterPK4Pathf+0x8e>
  2e7286:	1c08      	adds	r0, r1, #0
  2e7288:	f025 fb26 	bl	30c8d8 <_ZN9Character12allowCatchupEv>
  2e728c:	6823      	ldr	r3, [r4, #0]
  2e728e:	2100      	movs	r1, #0
  2e7290:	1c20      	adds	r0, r4, #0
  2e7292:	69db      	ldr	r3, [r3, #28]
  2e7294:	4798      	blx	r3
  2e7296:	68f3      	ldr	r3, [r6, #12]
  2e7298:	1c20      	adds	r0, r4, #0
  2e729a:	27a7      	movs	r7, #167
  2e729c:	1d9a      	adds	r2, r3, #6
  2e729e:	0092      	lsls	r2, r2, #2
  2e72a0:	3301      	adds	r3, #1
  2e72a2:	60f3      	str	r3, [r6, #12]
  2e72a4:	5194      	str	r4, [r2, r6]
  2e72a6:	6822      	ldr	r2, [r4, #0]
  2e72a8:	2386      	movs	r3, #134
  2e72aa:	005b      	lsls	r3, r3, #1
  2e72ac:	58d3      	ldr	r3, [r2, r3]
  2e72ae:	4798      	blx	r3
  2e72b0:	23c0      	movs	r3, #192
  2e72b2:	005b      	lsls	r3, r3, #1
  2e72b4:	58c1      	ldr	r1, [r0, r3]
  2e72b6:	2280      	movs	r2, #128
  2e72b8:	0592      	lsls	r2, r2, #22
  2e72ba:	430a      	orrs	r2, r1
  2e72bc:	50c2      	str	r2, [r0, r3]
  2e72be:	1c05      	adds	r5, r0, #0
  2e72c0:	4911      	ldr	r1, [pc, #68]	(2e7308 <_ZN4Race11addOpponentEP9CharacterPK4Pathf+0x98>)
  2e72c2:	4640      	mov	r0, r8
  2e72c4:	f797 ef62 	blx	27f18c <_stack+0x1ff18c>
  2e72c8:	4910      	ldr	r1, [pc, #64]	(2e730c <_ZN4Race11addOpponentEP9CharacterPK4Pathf+0x9c>)
  2e72ca:	f797 eef4 	blx	27f0b4 <_stack+0x1ff0b4>
  2e72ce:	00bf      	lsls	r7, r7, #2
  2e72d0:	51e8      	str	r0, [r5, r7]
  2e72d2:	2100      	movs	r1, #0
  2e72d4:	1c28      	adds	r0, r5, #0
  2e72d6:	f7ba fcfb 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2e72da:	1c28      	adds	r0, r5, #0
  2e72dc:	2101      	movs	r1, #1
  2e72de:	2201      	movs	r2, #1
  2e72e0:	f7cf fb2c 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e72e4:	2301      	movs	r3, #1
  2e72e6:	1c20      	adds	r0, r4, #0
  2e72e8:	4651      	mov	r1, sl
  2e72ea:	2200      	movs	r2, #0
  2e72ec:	f024 ff58 	bl	30c1a0 <_ZN9Character13setFollowPathEPK4Pathbi>
  2e72f0:	1c20      	adds	r0, r4, #0
  2e72f2:	2101      	movs	r1, #1
  2e72f4:	f028 fb2e 	bl	30f954 <_ZN9Character18setDriveRecklesslyEb>
  2e72f8:	2302      	movs	r3, #2
  2e72fa:	6173      	str	r3, [r6, #20]
  2e72fc:	2001      	movs	r0, #1
  2e72fe:	bc0c      	pop	{r2, r3}
  2e7300:	4690      	mov	r8, r2
  2e7302:	469a      	mov	sl, r3
  2e7304:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2e7306:	46c0      	nop			(mov r8, r8)
  2e7308:	447a0000 	.word	0x447a0000
  2e730c:	45610000 	.word	0x45610000
