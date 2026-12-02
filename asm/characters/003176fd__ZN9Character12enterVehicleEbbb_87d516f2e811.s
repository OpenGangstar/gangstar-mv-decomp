/* _ZN9Character12enterVehicleEbbb
 * Character::enterVehicle(bool, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66515
 * Address: 0x003176fd  Size: 0xa4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66515
 * Status: analysis listing
 */

003176fc <_ZN9Character12enterVehicleEbbb>:
  3176fc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3176fe:	4647      	mov	r7, r8
  317700:	b480      	push	{r7}
  317702:	1c16      	adds	r6, r2, #0
  317704:	2301      	movs	r3, #1
  317706:	2287      	movs	r2, #135
  317708:	425b      	negs	r3, r3
  31770a:	00d2      	lsls	r2, r2, #3
  31770c:	5083      	str	r3, [r0, r2]
  31770e:	4a23      	ldr	r2, [pc, #140]	(31779c <_ZN9Character12enterVehicleEbbb+0xa0>)
  317710:	25ab      	movs	r5, #171
  317712:	00ed      	lsls	r5, r5, #3
  317714:	5083      	str	r3, [r0, r2]
  317716:	3208      	adds	r2, #8
  317718:	1c04      	adds	r4, r0, #0
  31771a:	5083      	str	r3, [r0, r2]
  31771c:	b084      	sub	sp, #16
  31771e:	5940      	ldr	r0, [r0, r5]
  317720:	1c0f      	adds	r7, r1, #0
  317722:	f786 fefb 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  317726:	2800      	cmp	r0, #0
  317728:	d025      	beq.n	317776 <_ZN9Character12enterVehicleEbbb+0x7a>
  31772a:	25ab      	movs	r5, #171
  31772c:	00ed      	lsls	r5, r5, #3
  31772e:	f787 fd8d 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  317732:	5962      	ldr	r2, [r4, r5]
  317734:	1c21      	adds	r1, r4, #0
  317736:	f018 fc23 	bl	32ff80 <_ZNK16AnimationManager18getDrivingAnimListER9CharacterRK7Vehicle>
  31773a:	5960      	ldr	r0, [r4, r5]
  31773c:	239a      	movs	r3, #154
  31773e:	005b      	lsls	r3, r3, #1
  317740:	6802      	ldr	r2, [r0, #0]
  317742:	58d3      	ldr	r3, [r2, r3]
  317744:	4798      	blx	r3
  317746:	2800      	cmp	r0, #0
  317748:	d10a      	bne.n	317760 <_ZN9Character12enterVehicleEbbb+0x64>
  31774a:	2e00      	cmp	r6, #0
  31774c:	d103      	bne.n	317756 <_ZN9Character12enterVehicleEbbb+0x5a>
  31774e:	b004      	add	sp, #16
  317750:	bc04      	pop	{r2}
  317752:	4690      	mov	r8, r2
  317754:	bdf0      	pop	{r4, r5, r6, r7, pc}
  317756:	5961      	ldr	r1, [r4, r5]
  317758:	1c20      	adds	r0, r4, #0
  31775a:	f7f9 faf3 	bl	310d44 <_ZN9Character12getInVehicleER7Vehicle>
  31775e:	e7f6      	b.n	31774e <_ZN9Character12enterVehicleEbbb+0x52>
  317760:	5960      	ldr	r0, [r4, r5]
  317762:	1c39      	adds	r1, r7, #0
  317764:	f02e fe12 	bl	34638c <_ZNK7Vehicle12isDoorClosedEb>
  317768:	2800      	cmp	r0, #0
  31776a:	d0ee      	beq.n	31774a <_ZN9Character12enterVehicleEbbb+0x4e>
  31776c:	1c20      	adds	r0, r4, #0
  31776e:	1c39      	adds	r1, r7, #0
  317770:	f7ff ff68 	bl	317644 <_ZN9Character15openVehicleDoorEb>
  317774:	e7eb      	b.n	31774e <_ZN9Character12enterVehicleEbbb+0x52>
  317776:	5965      	ldr	r5, [r4, r5]
  317778:	6823      	ldr	r3, [r4, #0]
  31777a:	1c21      	adds	r1, r4, #0
  31777c:	46a8      	mov	r8, r5
  31777e:	ad01      	add	r5, sp, #4
  317780:	6ddb      	ldr	r3, [r3, #92]
  317782:	1c28      	adds	r0, r5, #0
  317784:	4798      	blx	r3
  317786:	1c29      	adds	r1, r5, #0
  317788:	4640      	mov	r0, r8
  31778a:	f02f fafd 	bl	346d88 <_ZN7Vehicle19getNearestDoorDummyEN6glitch4core8vector3dIfEE>
  31778e:	6922      	ldr	r2, [r4, #16]
  317790:	1c01      	adds	r1, r0, #0
  317792:	1c20      	adds	r0, r4, #0
  317794:	f7fe f88c 	bl	3158b0 <_ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeES3_>
  317798:	e7c7      	b.n	31772a <_ZN9Character12enterVehicleEbbb+0x2e>
  31779a:	46c0      	nop			(mov r8, r8)
  31779c:	00000434 	.word	0x00000434
