/* _ZN3NPC11applyDamageEiiP11LevelObject
 * NPC::applyDamage(int, int, LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62035
 * Address: 0x0032619d  Size: 0xdc
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62035
 * Status: analysis listing
 */

0032619c <_ZN3NPC11applyDamageEiiP11LevelObject>:
  32619c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  32619e:	4657      	mov	r7, sl
  3261a0:	4646      	mov	r6, r8
  3261a2:	b4c0      	push	{r6, r7}
  3261a4:	4d32      	ldr	r5, [pc, #200]	(326270 <_ZN3NPC11applyDamageEiiP11LevelObject+0xd4>)
  3261a6:	1c06      	adds	r6, r0, #0
  3261a8:	4688      	mov	r8, r1
  3261aa:	447d      	add	r5, pc
  3261ac:	4692      	mov	sl, r2
  3261ae:	1e1c      	subs	r4, r3, #0
  3261b0:	d004      	beq.n	3261bc <_ZN3NPC11applyDamageEiiP11LevelObject+0x20>
  3261b2:	1c20      	adds	r0, r4, #0
  3261b4:	f777 fb44 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  3261b8:	2800      	cmp	r0, #0
  3261ba:	d112      	bne.n	3261e2 <_ZN3NPC11applyDamageEiiP11LevelObject+0x46>
  3261bc:	1c23      	adds	r3, r4, #0
  3261be:	1c30      	adds	r0, r6, #0
  3261c0:	4641      	mov	r1, r8
  3261c2:	4652      	mov	r2, sl
  3261c4:	f7f0 fb76 	bl	3168b4 <_ZN9Character11applyDamageEiiP11LevelObject>
  3261c8:	69f3      	ldr	r3, [r6, #28]
  3261ca:	1c07      	adds	r7, r0, #0
  3261cc:	2b00      	cmp	r3, #0
  3261ce:	d014      	beq.n	3261fa <_ZN3NPC11applyDamageEiiP11LevelObject+0x5e>
  3261d0:	1c30      	adds	r0, r6, #0
  3261d2:	1c21      	adds	r1, r4, #0
  3261d4:	f7ff fe62 	bl	325e9c <_ZN3NPC14notifyAttackedEP11LevelObject>
  3261d8:	1c38      	adds	r0, r7, #0
  3261da:	bc0c      	pop	{r2, r3}
  3261dc:	4690      	mov	r8, r2
  3261de:	469a      	mov	sl, r3
  3261e0:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3261e2:	f79d fa8b 	bl	2c36fc <_ZN15FactionsManager11getInstanceEv>
  3261e6:	23b3      	movs	r3, #179
  3261e8:	00db      	lsls	r3, r3, #3
  3261ea:	58f1      	ldr	r1, [r6, r3]
  3261ec:	58e2      	ldr	r2, [r4, r3]
  3261ee:	f7fb fdcb 	bl	321d88 <_ZN15FactionsManager10isFriendlyEii>
  3261f2:	2700      	movs	r7, #0
  3261f4:	2800      	cmp	r0, #0
  3261f6:	d1ef      	bne.n	3261d8 <_ZN3NPC11applyDamageEiiP11LevelObject+0x3c>
  3261f8:	e7e0      	b.n	3261bc <_ZN3NPC11applyDamageEiiP11LevelObject+0x20>
  3261fa:	23af      	movs	r3, #175
  3261fc:	00db      	lsls	r3, r3, #3
  3261fe:	58f3      	ldr	r3, [r6, r3]
  326200:	2b00      	cmp	r3, #0
  326202:	dd14      	ble.n	32622e <_ZN3NPC11applyDamageEiiP11LevelObject+0x92>
  326204:	1c30      	adds	r0, r6, #0
  326206:	f778 f9c7 	bl	29e598 <_ZN17GameObjectManager5isCopEPK9Character>
  32620a:	2800      	cmp	r0, #0
  32620c:	d0e0      	beq.n	3261d0 <_ZN3NPC11applyDamageEiiP11LevelObject+0x34>
  32620e:	4b19      	ldr	r3, [pc, #100]	(326274 <_ZN3NPC11applyDamageEiiP11LevelObject+0xd8>)
  326210:	58eb      	ldr	r3, [r5, r3]
  326212:	681a      	ldr	r2, [r3, #0]
  326214:	1d13      	adds	r3, r2, #4
  326216:	1e51      	subs	r1, r2, #1
  326218:	418a      	sbcs	r2, r1
  32621a:	4252      	negs	r2, r2
  32621c:	4013      	ands	r3, r2
  32621e:	42a3      	cmp	r3, r4
  326220:	d1d6      	bne.n	3261d0 <_ZN3NPC11applyDamageEiiP11LevelObject+0x34>
  326222:	f762 f9fb 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  326226:	2104      	movs	r1, #4
  326228:	f7a3 feba 	bl	2c9fa0 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  32622c:	e7d0      	b.n	3261d0 <_ZN3NPC11applyDamageEiiP11LevelObject+0x34>
  32622e:	4b11      	ldr	r3, [pc, #68]	(326274 <_ZN3NPC11applyDamageEiiP11LevelObject+0xd8>)
  326230:	58eb      	ldr	r3, [r5, r3]
  326232:	681a      	ldr	r2, [r3, #0]
  326234:	1d13      	adds	r3, r2, #4
  326236:	1e51      	subs	r1, r2, #1
  326238:	418a      	sbcs	r2, r1
  32623a:	4252      	negs	r2, r2
  32623c:	4013      	ands	r3, r2
  32623e:	42a3      	cmp	r3, r4
  326240:	d1e0      	bne.n	326204 <_ZN3NPC11applyDamageEiiP11LevelObject+0x68>
  326242:	1c30      	adds	r0, r6, #0
  326244:	f778 f9a8 	bl	29e598 <_ZN17GameObjectManager5isCopEPK9Character>
  326248:	2800      	cmp	r0, #0
  32624a:	d005      	beq.n	326258 <_ZN3NPC11applyDamageEiiP11LevelObject+0xbc>
  32624c:	f762 f9e6 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  326250:	2109      	movs	r1, #9
  326252:	f7a3 fea5 	bl	2c9fa0 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  326256:	e7bb      	b.n	3261d0 <_ZN3NPC11applyDamageEiiP11LevelObject+0x34>
  326258:	1c30      	adds	r0, r6, #0
  32625a:	f778 f985 	bl	29e568 <_ZN17GameObjectManager9isCritterEP11LevelObject>
  32625e:	2800      	cmp	r0, #0
  326260:	d1b6      	bne.n	3261d0 <_ZN3NPC11applyDamageEiiP11LevelObject+0x34>
  326262:	f762 f9db 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  326266:	2108      	movs	r1, #8
  326268:	f7a3 fe9a 	bl	2c9fa0 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  32626c:	e7b0      	b.n	3261d0 <_ZN3NPC11applyDamageEiiP11LevelObject+0x34>
  32626e:	46c0      	nop			(mov r8, r8)
  326270:	0034d9da 	.word	0x0034d9da
  326274:	00002844 	.word	0x00002844
