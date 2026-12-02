/* _ZN9Character9setWeaponEi
 * Character::setWeapon(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70298
 * Address: 0x0030f1c5  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70298
 * Status: analysis listing
 */

0030f1c4 <_ZN9Character9setWeaponEi>:
  30f1c4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  30f1c6:	25d6      	movs	r5, #214
  30f1c8:	00ed      	lsls	r5, r5, #3
  30f1ca:	1c04      	adds	r4, r0, #0
  30f1cc:	4e1f      	ldr	r6, [pc, #124]	(30f24c <_ZN9Character9setWeaponEi+0x88>)
  30f1ce:	4b20      	ldr	r3, [pc, #128]	(30f250 <_ZN9Character9setWeaponEi+0x8c>)
  30f1d0:	5940      	ldr	r0, [r0, r5]
  30f1d2:	447e      	add	r6, pc
  30f1d4:	1c0f      	adds	r7, r1, #0
  30f1d6:	50e1      	str	r1, [r4, r3]
  30f1d8:	2800      	cmp	r0, #0
  30f1da:	d00c      	beq.n	30f1f6 <_ZN9Character9setWeaponEi+0x32>
  30f1dc:	f7b6 f9a2 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  30f1e0:	2801      	cmp	r0, #1
  30f1e2:	d021      	beq.n	30f228 <_ZN9Character9setWeaponEi+0x64>
  30f1e4:	4b1b      	ldr	r3, [pc, #108]	(30f254 <_ZN9Character9setWeaponEi+0x90>)
  30f1e6:	5961      	ldr	r1, [r4, r5]
  30f1e8:	58f3      	ldr	r3, [r6, r3]
  30f1ea:	6818      	ldr	r0, [r3, #0]
  30f1ec:	6803      	ldr	r3, [r0, #0]
  30f1ee:	68db      	ldr	r3, [r3, #12]
  30f1f0:	4798      	blx	r3
  30f1f2:	2300      	movs	r3, #0
  30f1f4:	5163      	str	r3, [r4, r5]
  30f1f6:	1c38      	adds	r0, r7, #0
  30f1f8:	f7b8 fd38 	bl	2c7c6c <_ZN13WeaponManager12createWeaponEi>
  30f1fc:	25d6      	movs	r5, #214
  30f1fe:	00ed      	lsls	r5, r5, #3
  30f200:	5160      	str	r0, [r4, r5]
  30f202:	1c20      	adds	r0, r4, #0
  30f204:	f78f f9b0 	bl	29e568 <_ZN17GameObjectManager9isCritterEP11LevelObject>
  30f208:	2800      	cmp	r0, #0
  30f20a:	d011      	beq.n	30f230 <_ZN9Character9setWeaponEi+0x6c>
  30f20c:	23d6      	movs	r3, #214
  30f20e:	00db      	lsls	r3, r3, #3
  30f210:	58e5      	ldr	r5, [r4, r3]
  30f212:	6822      	ldr	r2, [r4, #0]
  30f214:	23a0      	movs	r3, #160
  30f216:	005b      	lsls	r3, r3, #1
  30f218:	58d3      	ldr	r3, [r2, r3]
  30f21a:	1c20      	adds	r0, r4, #0
  30f21c:	4798      	blx	r3
  30f21e:	1c01      	adds	r1, r0, #0
  30f220:	1c28      	adds	r0, r5, #0
  30f222:	f7b6 fc31 	bl	2c5a88 <_ZN6Weapon6reloadEP11WeaponInfos>
  30f226:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  30f228:	5965      	ldr	r5, [r4, r5]
  30f22a:	2d00      	cmp	r5, #0
  30f22c:	d1f1      	bne.n	30f212 <_ZN9Character9setWeaponEi+0x4e>
  30f22e:	e7e2      	b.n	30f1f6 <_ZN9Character9setWeaponEi+0x32>
  30f230:	5960      	ldr	r0, [r4, r5]
  30f232:	f7b6 f977 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  30f236:	2801      	cmp	r0, #1
  30f238:	d1e8      	bne.n	30f20c <_ZN9Character9setWeaponEi+0x48>
  30f23a:	f790 f807 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30f23e:	5962      	ldr	r2, [r4, r5]
  30f240:	1c21      	adds	r1, r4, #0
  30f242:	f020 fe4b 	bl	32fedc <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon>
  30f246:	5965      	ldr	r5, [r4, r5]
  30f248:	e7e3      	b.n	30f212 <_ZN9Character9setWeaponEi+0x4e>
  30f24a:	46c0      	nop			(mov r8, r8)
  30f24c:	003649b2 	.word	0x003649b2
  30f250:	000006b4 	.word	0x000006b4
  30f254:	000021ac 	.word	0x000021ac
