/* _ZN9Character3aimEff
 * Character::aim(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61466
 * Address: 0x003177a1  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61466
 * Status: analysis listing
 */

003177a0 <_ZN9Character3aimEff>:
  3177a0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3177a2:	1c04      	adds	r4, r0, #0
  3177a4:	1c0f      	adds	r7, r1, #0
  3177a6:	1c16      	adds	r6, r2, #0
  3177a8:	f776 ffd2 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  3177ac:	2800      	cmp	r0, #0
  3177ae:	d10d      	bne.n	3177cc <_ZN9Character3aimEff+0x2c>
  3177b0:	f787 fd4c 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  3177b4:	1c21      	adds	r1, r4, #0
  3177b6:	312c      	adds	r1, #44
  3177b8:	2201      	movs	r2, #1
  3177ba:	f018 fb21 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  3177be:	23d7      	movs	r3, #215
  3177c0:	009b      	lsls	r3, r3, #2
  3177c2:	58e3      	ldr	r3, [r4, r3]
  3177c4:	1c05      	adds	r5, r0, #0
  3177c6:	4298      	cmp	r0, r3
  3177c8:	d023      	beq.n	317812 <_ZN9Character3aimEff+0x72>
  3177ca:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3177cc:	25ab      	movs	r5, #171
  3177ce:	00ed      	lsls	r5, r5, #3
  3177d0:	5960      	ldr	r0, [r4, r5]
  3177d2:	f786 fea3 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  3177d6:	2800      	cmp	r0, #0
  3177d8:	d02a      	beq.n	317830 <_ZN9Character3aimEff+0x90>
  3177da:	f787 fd37 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  3177de:	1c21      	adds	r1, r4, #0
  3177e0:	312c      	adds	r1, #44
  3177e2:	2202      	movs	r2, #2
  3177e4:	f018 fb0c 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  3177e8:	23cf      	movs	r3, #207
  3177ea:	009b      	lsls	r3, r3, #2
  3177ec:	58e3      	ldr	r3, [r4, r3]
  3177ee:	1c05      	adds	r5, r0, #0
  3177f0:	4298      	cmp	r0, r3
  3177f2:	d1ea      	bne.n	3177ca <_ZN9Character3aimEff+0x2a>
  3177f4:	23c0      	movs	r3, #192
  3177f6:	009b      	lsls	r3, r3, #2
  3177f8:	58e4      	ldr	r4, [r4, r3]
  3177fa:	f787 fd27 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  3177fe:	1c28      	adds	r0, r5, #0
  317800:	f018 faaa 	bl	32fd58 <_ZN16AnimationManager22getAnimationDescriptorEi>
  317804:	1c3a      	adds	r2, r7, #0
  317806:	6841      	ldr	r1, [r0, #4]
  317808:	1c33      	adds	r3, r6, #0
  31780a:	1c20      	adds	r0, r4, #0
  31780c:	f01b fc42 	bl	333094 <_ZN20AnimatorTreeSelector18setBlend2_5WeightsEiff>
  317810:	e7db      	b.n	3177ca <_ZN9Character3aimEff+0x2a>
  317812:	23c0      	movs	r3, #192
  317814:	009b      	lsls	r3, r3, #2
  317816:	58e4      	ldr	r4, [r4, r3]
  317818:	f787 fd18 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  31781c:	1c28      	adds	r0, r5, #0
  31781e:	f018 fa9b 	bl	32fd58 <_ZN16AnimationManager22getAnimationDescriptorEi>
  317822:	1c3a      	adds	r2, r7, #0
  317824:	6841      	ldr	r1, [r0, #4]
  317826:	1c33      	adds	r3, r6, #0
  317828:	1c20      	adds	r0, r4, #0
  31782a:	f01b fa65 	bl	332cf8 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff>
  31782e:	e7cc      	b.n	3177ca <_ZN9Character3aimEff+0x2a>
  317830:	5960      	ldr	r0, [r4, r5]
  317832:	f786 fe67 	bl	29e504 <_ZN17GameObjectManager6isMotoEP11LevelObject>
  317836:	2800      	cmp	r0, #0
  317838:	d0ba      	beq.n	3177b0 <_ZN9Character3aimEff+0x10>
  31783a:	e7ce      	b.n	3177da <_ZN9Character3aimEff+0x3a>
