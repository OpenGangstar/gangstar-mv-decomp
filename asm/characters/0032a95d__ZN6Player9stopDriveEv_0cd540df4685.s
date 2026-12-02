/* _ZN6Player9stopDriveEv
 * Player::stopDrive()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67714
 * Address: 0x0032a95d  Size: 0xa8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67714
 * Status: analysis listing
 */

0032a95c <_ZN6Player9stopDriveEv>:
  32a95c:	b5f0      	push	{r4, r5, r6, r7, lr}
  32a95e:	4657      	mov	r7, sl
  32a960:	4646      	mov	r6, r8
  32a962:	b4c0      	push	{r6, r7}
  32a964:	4c24      	ldr	r4, [pc, #144]	(32a9f8 <_ZN6Player9stopDriveEv+0x9c>)
  32a966:	1d06      	adds	r6, r0, #4
  32a968:	1c05      	adds	r5, r0, #0
  32a96a:	b085      	sub	sp, #20
  32a96c:	1c30      	adds	r0, r6, #0
  32a96e:	447c      	add	r4, pc
  32a970:	f7e1 fd7e 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  32a974:	2800      	cmp	r0, #0
  32a976:	d104      	bne.n	32a982 <_ZN6Player9stopDriveEv+0x26>
  32a978:	b005      	add	sp, #20
  32a97a:	bc0c      	pop	{r2, r3}
  32a97c:	4690      	mov	r8, r2
  32a97e:	469a      	mov	sl, r3
  32a980:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32a982:	1c28      	adds	r0, r5, #0
  32a984:	f7ff ff82 	bl	32a88c <_ZN6Player12delockTargetEv>
  32a988:	4b1c      	ldr	r3, [pc, #112]	(32a9fc <_ZN6Player9stopDriveEv+0xa0>)
  32a98a:	af01      	add	r7, sp, #4
  32a98c:	1c31      	adds	r1, r6, #0
  32a98e:	469a      	mov	sl, r3
  32a990:	58eb      	ldr	r3, [r5, r3]
  32a992:	1c38      	adds	r0, r7, #0
  32a994:	4698      	mov	r8, r3
  32a996:	686b      	ldr	r3, [r5, #4]
  32a998:	6ddb      	ldr	r3, [r3, #92]
  32a99a:	4798      	blx	r3
  32a99c:	1c39      	adds	r1, r7, #0
  32a99e:	4640      	mov	r0, r8
  32a9a0:	f01c f9f2 	bl	346d88 <_ZN7Vehicle19getNearestDoorDummyEN6glitch4core8vector3dIfEE>
  32a9a4:	1c01      	adds	r1, r0, #0
  32a9a6:	4640      	mov	r0, r8
  32a9a8:	f01b fcca 	bl	346340 <_ZNK7Vehicle10isLeftDoorEPKN6glitch5scene10ISceneNodeE>
  32a9ac:	1c06      	adds	r6, r0, #0
  32a9ae:	f7de f9eb 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  32a9b2:	f7dc f9d1 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  32a9b6:	2800      	cmp	r0, #0
  32a9b8:	d110      	bne.n	32a9dc <_ZN6Player9stopDriveEv+0x80>
  32a9ba:	4653      	mov	r3, sl
  32a9bc:	58ea      	ldr	r2, [r5, r3]
  32a9be:	2392      	movs	r3, #146
  32a9c0:	005b      	lsls	r3, r3, #1
  32a9c2:	5cd3      	ldrb	r3, [r2, r3]
  32a9c4:	2b00      	cmp	r3, #0
  32a9c6:	d109      	bne.n	32a9dc <_ZN6Player9stopDriveEv+0x80>
  32a9c8:	f026 fa50 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  32a9cc:	1c31      	adds	r1, r6, #0
  32a9ce:	f025 ff2b 	bl	350828 <_ZN13CameraManager8goToSideEb>
  32a9d2:	4b0b      	ldr	r3, [pc, #44]	(32aa00 <_ZN6Player9stopDriveEv+0xa4>)
  32a9d4:	58e3      	ldr	r3, [r4, r3]
  32a9d6:	6818      	ldr	r0, [r3, #0]
  32a9d8:	f78a ff32 	bl	2b5840 <_ZN11CHudManager16deactivateScreenEv>
  32a9dc:	f7de f9d4 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  32a9e0:	f7dc f9ba 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  32a9e4:	2301      	movs	r3, #1
  32a9e6:	1c02      	adds	r2, r0, #0
  32a9e8:	405a      	eors	r2, r3
  32a9ea:	0612      	lsls	r2, r2, #24
  32a9ec:	0e12      	lsrs	r2, r2, #24
  32a9ee:	1c28      	adds	r0, r5, #0
  32a9f0:	2100      	movs	r1, #0
  32a9f2:	f7ff f81d 	bl	329a30 <_ZN6Player10_SetTargetEP11LevelObjectb>
  32a9f6:	e7bf      	b.n	32a978 <_ZN6Player9stopDriveEv+0x1c>
  32a9f8:	00349216 	.word	0x00349216
  32a9fc:	0000055c 	.word	0x0000055c
  32aa00:	000034a4 	.word	0x000034a4
