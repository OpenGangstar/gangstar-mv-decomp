/* _ZN9Character8meleeHitEv
 * Character::meleeHit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63046
 * Address: 0x0031704d  Size: 0x348
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63046
 * Status: analysis listing
 */

0031704c <_ZN9Character8meleeHitEv>:
  31704c:	b5f0      	push	{r4, r5, r6, r7, lr}
  31704e:	6802      	ldr	r2, [r0, #0]
  317050:	4dc4      	ldr	r5, [pc, #784]	(317364 <_ZN9Character8meleeHitEv+0x318>)
  317052:	2388      	movs	r3, #136
  317054:	005b      	lsls	r3, r3, #1
  317056:	b0a1      	sub	sp, #132
  317058:	58d3      	ldr	r3, [r2, r3]
  31705a:	447d      	add	r5, pc
  31705c:	1c04      	adds	r4, r0, #0
  31705e:	4798      	blx	r3
  317060:	2800      	cmp	r0, #0
  317062:	d00c      	beq.n	31707e <_ZN9Character8meleeHitEv+0x32>
  317064:	4bc0      	ldr	r3, [pc, #768]	(317368 <_ZN9Character8meleeHitEv+0x31c>)
  317066:	2100      	movs	r1, #0
  317068:	2201      	movs	r2, #1
  31706a:	50e1      	str	r1, [r4, r3]
  31706c:	2387      	movs	r3, #135
  31706e:	00db      	lsls	r3, r3, #3
  317070:	4252      	negs	r2, r2
  317072:	50e2      	str	r2, [r4, r3]
  317074:	2386      	movs	r3, #134
  317076:	00db      	lsls	r3, r3, #3
  317078:	54e1      	strb	r1, [r4, r3]
  31707a:	b021      	add	sp, #132
  31707c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31707e:	1c20      	adds	r0, r4, #0
  317080:	f7f5 f9f6 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  317084:	2800      	cmp	r0, #0
  317086:	d000      	beq.n	31708a <_ZN9Character8meleeHitEv+0x3e>
  317088:	e0c7      	b.n	31721a <_ZN9Character8meleeHitEv+0x1ce>
  31708a:	1c26      	adds	r6, r4, #0
  31708c:	362c      	adds	r6, #44
  31708e:	1c30      	adds	r0, r6, #0
  317090:	2167      	movs	r1, #103
  317092:	f01e fac1 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  317096:	2800      	cmp	r0, #0
  317098:	d000      	beq.n	31709c <_ZN9Character8meleeHitEv+0x50>
  31709a:	e0b7      	b.n	31720c <_ZN9Character8meleeHitEv+0x1c0>
  31709c:	49b2      	ldr	r1, [pc, #712]	(317368 <_ZN9Character8meleeHitEv+0x31c>)
  31709e:	5860      	ldr	r0, [r4, r1]
  3170a0:	2800      	cmp	r0, #0
  3170a2:	dd05      	ble.n	3170b0 <_ZN9Character8meleeHitEv+0x64>
  3170a4:	2387      	movs	r3, #135
  3170a6:	00db      	lsls	r3, r3, #3
  3170a8:	58e2      	ldr	r2, [r4, r3]
  3170aa:	3201      	adds	r2, #1
  3170ac:	d100      	bne.n	3170b0 <_ZN9Character8meleeHitEv+0x64>
  3170ae:	e0ce      	b.n	31724e <_ZN9Character8meleeHitEv+0x202>
  3170b0:	6822      	ldr	r2, [r4, #0]
  3170b2:	239e      	movs	r3, #158
  3170b4:	005b      	lsls	r3, r3, #1
  3170b6:	58d3      	ldr	r3, [r2, r3]
  3170b8:	1c20      	adds	r0, r4, #0
  3170ba:	4798      	blx	r3
  3170bc:	f7ae fa32 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  3170c0:	2801      	cmp	r0, #1
  3170c2:	d100      	bne.n	3170c6 <_ZN9Character8meleeHitEv+0x7a>
  3170c4:	e0bc      	b.n	317240 <_ZN9Character8meleeHitEv+0x1f4>
  3170c6:	f788 f8c1 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  3170ca:	2387      	movs	r3, #135
  3170cc:	00db      	lsls	r3, r3, #3
  3170ce:	58e3      	ldr	r3, [r4, r3]
  3170d0:	330d      	adds	r3, #13
  3170d2:	1c31      	adds	r1, r6, #0
  3170d4:	2267      	movs	r2, #103
  3170d6:	9300      	str	r3, [sp, #0]
  3170d8:	1c33      	adds	r3, r6, #0
  3170da:	f018 fead 	bl	32fe38 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  3170de:	f788 f8b5 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  3170e2:	1c31      	adds	r1, r6, #0
  3170e4:	2267      	movs	r2, #103
  3170e6:	f018 fe8b 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  3170ea:	2800      	cmp	r0, #0
  3170ec:	ddc5      	ble.n	31707a <_ZN9Character8meleeHitEv+0x2e>
  3170ee:	4a9f      	ldr	r2, [pc, #636]	(31736c <_ZN9Character8meleeHitEv+0x320>)
  3170f0:	2301      	movs	r3, #1
  3170f2:	425b      	negs	r3, r3
  3170f4:	2101      	movs	r1, #1
  3170f6:	50a3      	str	r3, [r4, r2]
  3170f8:	6822      	ldr	r2, [r4, #0]
  3170fa:	9100      	str	r1, [sp, #0]
  3170fc:	217d      	movs	r1, #125
  3170fe:	9101      	str	r1, [sp, #4]
  317100:	499b      	ldr	r1, [pc, #620]	(317370 <_ZN9Character8meleeHitEv+0x324>)
  317102:	23c4      	movs	r3, #196
  317104:	005b      	lsls	r3, r3, #1
  317106:	5869      	ldr	r1, [r5, r1]
  317108:	1c20      	adds	r0, r4, #0
  31710a:	9102      	str	r1, [sp, #8]
  31710c:	58d5      	ldr	r5, [r2, r3]
  31710e:	22fe      	movs	r2, #254
  317110:	0592      	lsls	r2, r2, #22
  317112:	2167      	movs	r1, #103
  317114:	2300      	movs	r3, #0
  317116:	47a8      	blx	r5
  317118:	f76b f976 	bl	282408 <_ZN11Application11GetInstanceEv>
  31711c:	4b95      	ldr	r3, [pc, #596]	(317374 <_ZN9Character8meleeHitEv+0x328>)
  31711e:	58c3      	ldr	r3, [r0, r3]
  317120:	6a18      	ldr	r0, [r3, #32]
  317122:	6803      	ldr	r3, [r0, #0]
  317124:	691b      	ldr	r3, [r3, #16]
  317126:	4798      	blx	r3
  317128:	22fa      	movs	r2, #250
  31712a:	4b93      	ldr	r3, [pc, #588]	(317378 <_ZN9Character8meleeHitEv+0x32c>)
  31712c:	00d2      	lsls	r2, r2, #3
  31712e:	1880      	adds	r0, r0, r2
  317130:	50e0      	str	r0, [r4, r3]
  317132:	1c20      	adds	r0, r4, #0
  317134:	f7ff fe1c 	bl	316d70 <_ZNK9Character14isInMeleeRangeEv>
  317138:	2800      	cmp	r0, #0
  31713a:	d078      	beq.n	31722e <_ZN9Character8meleeHitEv+0x1e2>
  31713c:	2587      	movs	r5, #135
  31713e:	00ed      	lsls	r5, r5, #3
  317140:	f7f6 fb9a 	bl	30d878 <_ZN19CharacterSFXManager11getInstanceEv>
  317144:	5962      	ldr	r2, [r4, r5]
  317146:	1c21      	adds	r1, r4, #0
  317148:	f054 fd16 	bl	36bb78 <_ZNK19CharacterSFXManager17playMeleeWooshSFXEP9Characteri>
  31714c:	f7f6 fb94 	bl	30d878 <_ZN19CharacterSFXManager11getInstanceEv>
  317150:	5962      	ldr	r2, [r4, r5]
  317152:	4d8a      	ldr	r5, [pc, #552]	(31737c <_ZN9Character8meleeHitEv+0x330>)
  317154:	1c21      	adds	r1, r4, #0
  317156:	f055 fe27 	bl	36cda8 <_ZNK19CharacterSFXManager18playMeleeAttackSFXEP9Characteri>
  31715a:	5961      	ldr	r1, [r4, r5]
  31715c:	ae1d      	add	r6, sp, #116
  31715e:	1c30      	adds	r0, r6, #0
  317160:	680b      	ldr	r3, [r1, #0]
  317162:	6ddb      	ldr	r3, [r3, #92]
  317164:	4798      	blx	r3
  317166:	1c20      	adds	r0, r4, #0
  317168:	1c31      	adds	r1, r6, #0
  31716a:	2200      	movs	r2, #0
  31716c:	f7f6 f912 	bl	30d394 <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb>
  317170:	1c20      	adds	r0, r4, #0
  317172:	f7f5 f97d 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  317176:	2800      	cmp	r0, #0
  317178:	d16e      	bne.n	317258 <_ZN9Character8meleeHitEv+0x20c>
  31717a:	2387      	movs	r3, #135
  31717c:	00db      	lsls	r3, r3, #3
  31717e:	58e3      	ldr	r3, [r4, r3]
  317180:	2b02      	cmp	r3, #2
  317182:	d100      	bne.n	317186 <_ZN9Character8meleeHitEv+0x13a>
  317184:	e09e      	b.n	3172c4 <_ZN9Character8meleeHitEv+0x278>
  317186:	4d7d      	ldr	r5, [pc, #500]	(31737c <_ZN9Character8meleeHitEv+0x330>)
  317188:	5960      	ldr	r0, [r4, r5]
  31718a:	f786 fb59 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  31718e:	2800      	cmp	r0, #0
  317190:	d022      	beq.n	3171d8 <_ZN9Character8meleeHitEv+0x18c>
  317192:	5965      	ldr	r5, [r4, r5]
  317194:	4b7a      	ldr	r3, [pc, #488]	(317380 <_ZN9Character8meleeHitEv+0x334>)
  317196:	58eb      	ldr	r3, [r5, r3]
  317198:	2b00      	cmp	r3, #0
  31719a:	d11d      	bne.n	3171d8 <_ZN9Character8meleeHitEv+0x18c>
  31719c:	1c28      	adds	r0, r5, #0
  31719e:	f7f5 f967 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  3171a2:	2800      	cmp	r0, #0
  3171a4:	d000      	beq.n	3171a8 <_ZN9Character8meleeHitEv+0x15c>
  3171a6:	e0ce      	b.n	317346 <_ZN9Character8meleeHitEv+0x2fa>
  3171a8:	4b76      	ldr	r3, [pc, #472]	(317384 <_ZN9Character8meleeHitEv+0x338>)
  3171aa:	2201      	movs	r2, #1
  3171ac:	1c28      	adds	r0, r5, #0
  3171ae:	54ea      	strb	r2, [r5, r3]
  3171b0:	2387      	movs	r3, #135
  3171b2:	00db      	lsls	r3, r3, #3
  3171b4:	58e2      	ldr	r2, [r4, r3]
  3171b6:	4b6d      	ldr	r3, [pc, #436]	(31736c <_ZN9Character8meleeHitEv+0x320>)
  3171b8:	50ea      	str	r2, [r5, r3]
  3171ba:	f7f5 f959 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  3171be:	2800      	cmp	r0, #0
  3171c0:	d10a      	bne.n	3171d8 <_ZN9Character8meleeHitEv+0x18c>
  3171c2:	6823      	ldr	r3, [r4, #0]
  3171c4:	ae08      	add	r6, sp, #32
  3171c6:	1c30      	adds	r0, r6, #0
  3171c8:	1c21      	adds	r1, r4, #0
  3171ca:	6ddb      	ldr	r3, [r3, #92]
  3171cc:	4798      	blx	r3
  3171ce:	1c28      	adds	r0, r5, #0
  3171d0:	1c31      	adds	r1, r6, #0
  3171d2:	2200      	movs	r2, #0
  3171d4:	f7f6 f8de 	bl	30d394 <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb>
  3171d8:	6822      	ldr	r2, [r4, #0]
  3171da:	239e      	movs	r3, #158
  3171dc:	005b      	lsls	r3, r3, #1
  3171de:	58d3      	ldr	r3, [r2, r3]
  3171e0:	1c20      	adds	r0, r4, #0
  3171e2:	4798      	blx	r3
  3171e4:	f7ae f9b0 	bl	2c5548 <_ZNK6Weapon9getDamageEv>
  3171e8:	2387      	movs	r3, #135
  3171ea:	00db      	lsls	r3, r3, #3
  3171ec:	58e1      	ldr	r1, [r4, r3]
  3171ee:	22b8      	movs	r2, #184
  3171f0:	3902      	subs	r1, #2
  3171f2:	424b      	negs	r3, r1
  3171f4:	4159      	adcs	r1, r3
  3171f6:	4b61      	ldr	r3, [pc, #388]	(31737c <_ZN9Character8meleeHitEv+0x330>)
  3171f8:	3101      	adds	r1, #1
  3171fa:	4341      	muls	r1, r0
  3171fc:	58e3      	ldr	r3, [r4, r3]
  3171fe:	681d      	ldr	r5, [r3, #0]
  317200:	1c18      	adds	r0, r3, #0
  317202:	1c23      	adds	r3, r4, #0
  317204:	58ad      	ldr	r5, [r5, r2]
  317206:	2201      	movs	r2, #1
  317208:	47a8      	blx	r5
  31720a:	e736      	b.n	31707a <_ZN9Character8meleeHitEv+0x2e>
  31720c:	1c30      	adds	r0, r6, #0
  31720e:	f01d fcdb 	bl	334bc8 <_ZNK17CharacterAnimator20isMainAnimationEndedEv>
  317212:	2800      	cmp	r0, #0
  317214:	d100      	bne.n	317218 <_ZN9Character8meleeHitEv+0x1cc>
  317216:	e730      	b.n	31707a <_ZN9Character8meleeHitEv+0x2e>
  317218:	e740      	b.n	31709c <_ZN9Character8meleeHitEv+0x50>
  31721a:	f76b f8f5 	bl	282408 <_ZN11Application11GetInstanceEv>
  31721e:	4b5a      	ldr	r3, [pc, #360]	(317388 <_ZN9Character8meleeHitEv+0x33c>)
  317220:	58c0      	ldr	r0, [r0, r3]
  317222:	f7a9 ff85 	bl	2c1130 <_ZNK15CControlManager8isLockedEv>
  317226:	2800      	cmp	r0, #0
  317228:	d100      	bne.n	31722c <_ZN9Character8meleeHitEv+0x1e0>
  31722a:	e72e      	b.n	31708a <_ZN9Character8meleeHitEv+0x3e>
  31722c:	e71a      	b.n	317064 <_ZN9Character8meleeHitEv+0x18>
  31722e:	f7f6 fb23 	bl	30d878 <_ZN19CharacterSFXManager11getInstanceEv>
  317232:	2387      	movs	r3, #135
  317234:	00db      	lsls	r3, r3, #3
  317236:	58e2      	ldr	r2, [r4, r3]
  317238:	1c21      	adds	r1, r4, #0
  31723a:	f054 fc9d 	bl	36bb78 <_ZNK19CharacterSFXManager17playMeleeWooshSFXEP9Characteri>
  31723e:	e71c      	b.n	31707a <_ZN9Character8meleeHitEv+0x2e>
  317240:	f788 f804 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  317244:	2387      	movs	r3, #135
  317246:	00db      	lsls	r3, r3, #3
  317248:	58e3      	ldr	r3, [r4, r3]
  31724a:	336e      	adds	r3, #110
  31724c:	e741      	b.n	3170d2 <_ZN9Character8meleeHitEv+0x86>
  31724e:	2200      	movs	r2, #0
  317250:	3801      	subs	r0, #1
  317252:	50e2      	str	r2, [r4, r3]
  317254:	5060      	str	r0, [r4, r1]
  317256:	e72b      	b.n	3170b0 <_ZN9Character8meleeHitEv+0x64>
  317258:	6823      	ldr	r3, [r4, #0]
  31725a:	ae1a      	add	r6, sp, #104
  31725c:	1c30      	adds	r0, r6, #0
  31725e:	6ddb      	ldr	r3, [r3, #92]
  317260:	1c21      	adds	r1, r4, #0
  317262:	4798      	blx	r3
  317264:	5961      	ldr	r1, [r4, r5]
  317266:	ad17      	add	r5, sp, #92
  317268:	1c28      	adds	r0, r5, #0
  31726a:	680b      	ldr	r3, [r1, #0]
  31726c:	6ddb      	ldr	r3, [r3, #92]
  31726e:	4798      	blx	r3
  317270:	6869      	ldr	r1, [r5, #4]
  317272:	6870      	ldr	r0, [r6, #4]
  317274:	f767 eb16 	blx	27e8a4 <_stack+0x1fe8a4>
  317278:	68a9      	ldr	r1, [r5, #8]
  31727a:	1c07      	adds	r7, r0, #0
  31727c:	68b0      	ldr	r0, [r6, #8]
  31727e:	f767 eb12 	blx	27e8a4 <_stack+0x1fe8a4>
  317282:	9917      	ldr	r1, [sp, #92]
  317284:	1c06      	adds	r6, r0, #0
  317286:	981a      	ldr	r0, [sp, #104]
  317288:	f767 eb0c 	blx	27e8a4 <_stack+0x1fe8a4>
  31728c:	ad14      	add	r5, sp, #80
  31728e:	60ae      	str	r6, [r5, #8]
  317290:	9014      	str	r0, [sp, #80]
  317292:	606f      	str	r7, [r5, #4]
  317294:	1c28      	adds	r0, r5, #0
  317296:	f778 fdef 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  31729a:	6823      	ldr	r3, [r4, #0]
  31729c:	ad11      	add	r5, sp, #68
  31729e:	1c28      	adds	r0, r5, #0
  3172a0:	6e9b      	ldr	r3, [r3, #104]
  3172a2:	1c21      	adds	r1, r4, #0
  3172a4:	4798      	blx	r3
  3172a6:	23aa      	movs	r3, #170
  3172a8:	00db      	lsls	r3, r3, #3
  3172aa:	6868      	ldr	r0, [r5, #4]
  3172ac:	4937      	ldr	r1, [pc, #220]	(31738c <_ZN9Character8meleeHitEv+0x340>)
  3172ae:	58e5      	ldr	r5, [r4, r3]
  3172b0:	f767 ef6c 	blx	27f18c <_stack+0x1ff18c>
  3172b4:	9e11      	ldr	r6, [sp, #68]
  3172b6:	4935      	ldr	r1, [pc, #212]	(31738c <_ZN9Character8meleeHitEv+0x340>)
  3172b8:	6468      	str	r0, [r5, #68]
  3172ba:	1c30      	adds	r0, r6, #0
  3172bc:	f767 ef66 	blx	27f18c <_stack+0x1ff18c>
  3172c0:	6428      	str	r0, [r5, #64]
  3172c2:	e75a      	b.n	31717a <_ZN9Character8meleeHitEv+0x12e>
  3172c4:	6823      	ldr	r3, [r4, #0]
  3172c6:	259e      	movs	r5, #158
  3172c8:	006d      	lsls	r5, r5, #1
  3172ca:	595b      	ldr	r3, [r3, r5]
  3172cc:	1c20      	adds	r0, r4, #0
  3172ce:	4798      	blx	r3
  3172d0:	f7ae f928 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  3172d4:	2802      	cmp	r0, #2
  3172d6:	d000      	beq.n	3172da <_ZN9Character8meleeHitEv+0x28e>
  3172d8:	e755      	b.n	317186 <_ZN9Character8meleeHitEv+0x13a>
  3172da:	6822      	ldr	r2, [r4, #0]
  3172dc:	23bc      	movs	r3, #188
  3172de:	005b      	lsls	r3, r3, #1
  3172e0:	58d3      	ldr	r3, [r2, r3]
  3172e2:	ae0e      	add	r6, sp, #56
  3172e4:	1c30      	adds	r0, r6, #0
  3172e6:	9307      	str	r3, [sp, #28]
  3172e8:	6dd3      	ldr	r3, [r2, #92]
  3172ea:	1c21      	adds	r1, r4, #0
  3172ec:	4798      	blx	r3
  3172ee:	6823      	ldr	r3, [r4, #0]
  3172f0:	af0b      	add	r7, sp, #44
  3172f2:	1c21      	adds	r1, r4, #0
  3172f4:	1c38      	adds	r0, r7, #0
  3172f6:	6e9b      	ldr	r3, [r3, #104]
  3172f8:	4798      	blx	r3
  3172fa:	6823      	ldr	r3, [r4, #0]
  3172fc:	1c20      	adds	r0, r4, #0
  3172fe:	595b      	ldr	r3, [r3, r5]
  317300:	4798      	blx	r3
  317302:	f7ae f919 	bl	2c5538 <_ZNK6Weapon8getRangeEv>
  317306:	9006      	str	r0, [sp, #24]
  317308:	6823      	ldr	r3, [r4, #0]
  31730a:	1c20      	adds	r0, r4, #0
  31730c:	595b      	ldr	r3, [r3, r5]
  31730e:	4798      	blx	r3
  317310:	f7ae f90e 	bl	2c5530 <_ZNK6Weapon8getAngleEv>
  317314:	9005      	str	r0, [sp, #20]
  317316:	6823      	ldr	r3, [r4, #0]
  317318:	1c20      	adds	r0, r4, #0
  31731a:	595b      	ldr	r3, [r3, r5]
  31731c:	4798      	blx	r3
  31731e:	f7ae f913 	bl	2c5548 <_ZNK6Weapon9getDamageEv>
  317322:	1c05      	adds	r5, r0, #0
  317324:	9806      	ldr	r0, [sp, #24]
  317326:	f767 ed34 	blx	27ed90 <_stack+0x1fed90>
  31732a:	9000      	str	r0, [sp, #0]
  31732c:	9805      	ldr	r0, [sp, #20]
  31732e:	f767 ed30 	blx	27ed90 <_stack+0x1fed90>
  317332:	006d      	lsls	r5, r5, #1
  317334:	9001      	str	r0, [sp, #4]
  317336:	1c21      	adds	r1, r4, #0
  317338:	1c20      	adds	r0, r4, #0
  31733a:	9502      	str	r5, [sp, #8]
  31733c:	1c32      	adds	r2, r6, #0
  31733e:	1c3b      	adds	r3, r7, #0
  317340:	9c07      	ldr	r4, [sp, #28]
  317342:	47a0      	blx	r4
  317344:	e699      	b.n	31707a <_ZN9Character8meleeHitEv+0x2e>
  317346:	4b12      	ldr	r3, [pc, #72]	(317390 <_ZN9Character8meleeHitEv+0x344>)
  317348:	58eb      	ldr	r3, [r5, r3]
  31734a:	07da      	lsls	r2, r3, #31
  31734c:	d500      	bpl.n	317350 <_ZN9Character8meleeHitEv+0x304>
  31734e:	e743      	b.n	3171d8 <_ZN9Character8meleeHitEv+0x18c>
  317350:	21fa      	movs	r1, #250
  317352:	1c28      	adds	r0, r5, #0
  317354:	0049      	lsls	r1, r1, #1
  317356:	f7f6 f9af 	bl	30d6b8 <_ZN9Character11hasAttackedEj>
  31735a:	2800      	cmp	r0, #0
  31735c:	d000      	beq.n	317360 <_ZN9Character8meleeHitEv+0x314>
  31735e:	e73b      	b.n	3171d8 <_ZN9Character8meleeHitEv+0x18c>
  317360:	e722      	b.n	3171a8 <_ZN9Character8meleeHitEv+0x15c>
  317362:	46c0      	nop			(mov r8, r8)
  317364:	0035cb2a 	.word	0x0035cb2a
  317368:	00000434 	.word	0x00000434
  31736c:	0000043c 	.word	0x0000043c
  317370:	00002eac 	.word	0x00002eac
  317374:	000179bc 	.word	0x000179bc
  317378:	00000684 	.word	0x00000684
  31737c:	0000064c 	.word	0x0000064c
  317380:	000005ac 	.word	0x000005ac
  317384:	00000451 	.word	0x00000451
  317388:	000179e4 	.word	0x000179e4
  31738c:	447a0000 	.word	0x447a0000
  317390:	00000584 	.word	0x00000584
