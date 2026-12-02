/* _ZN4Item3addEv
 * Item::add()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64489
 * Address: 0x003221d9  Size: 0x180
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64489
 * Status: analysis listing
 */

003221d8 <_ZN4Item3addEv>:
  3221d8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3221da:	4c5a      	ldr	r4, [pc, #360]	(322344 <_ZN4Item3addEv+0x16c>)
  3221dc:	6d03      	ldr	r3, [r0, #80]
  3221de:	1c05      	adds	r5, r0, #0
  3221e0:	447c      	add	r4, pc
  3221e2:	2b0f      	cmp	r3, #15
  3221e4:	d80e      	bhi.n	322204 <_ZN4Item3addEv+0x2c>
  3221e6:	4a58      	ldr	r2, [pc, #352]	(322348 <_ZN4Item3addEv+0x170>)
  3221e8:	009b      	lsls	r3, r3, #2
  3221ea:	18a2      	adds	r2, r4, r2
  3221ec:	58d3      	ldr	r3, [r2, r3]
  3221ee:	189a      	adds	r2, r3, r2
  3221f0:	4697      	mov	pc, r2
  3221f2:	2109      	movs	r1, #9
  3221f4:	f7ff ff76 	bl	3220e4 <_ZN4Item9addWeaponEi>
  3221f8:	2360      	movs	r3, #96
  3221fa:	5eea      	ldrsh	r2, [r5, r3]
  3221fc:	1c28      	adds	r0, r5, #0
  3221fe:	2101      	movs	r1, #1
  322200:	f7ff ffbc 	bl	32217c <_ZN4Item7addAmmoEii>
  322204:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  322206:	210b      	movs	r1, #11
  322208:	f7ff ff6c 	bl	3220e4 <_ZN4Item9addWeaponEi>
  32220c:	2360      	movs	r3, #96
  32220e:	5eea      	ldrsh	r2, [r5, r3]
  322210:	1c28      	adds	r0, r5, #0
  322212:	2105      	movs	r1, #5
  322214:	f7ff ffb2 	bl	32217c <_ZN4Item7addAmmoEii>
  322218:	e7f4      	b.n	322204 <_ZN4Item3addEv+0x2c>
  32221a:	210e      	movs	r1, #14
  32221c:	f7ff ff62 	bl	3220e4 <_ZN4Item9addWeaponEi>
  322220:	2360      	movs	r3, #96
  322222:	5eea      	ldrsh	r2, [r5, r3]
  322224:	1c28      	adds	r0, r5, #0
  322226:	2108      	movs	r1, #8
  322228:	f7ff ffa8 	bl	32217c <_ZN4Item7addAmmoEii>
  32222c:	e7ea      	b.n	322204 <_ZN4Item3addEv+0x2c>
  32222e:	4b47      	ldr	r3, [pc, #284]	(32234c <_ZN4Item3addEv+0x174>)
  322230:	2660      	movs	r6, #96
  322232:	5fa9      	ldrsh	r1, [r5, r6]
  322234:	58e3      	ldr	r3, [r4, r3]
  322236:	4a46      	ldr	r2, [pc, #280]	(322350 <_ZN4Item3addEv+0x178>)
  322238:	6818      	ldr	r0, [r3, #0]
  32223a:	f006 f8a5 	bl	328388 <_ZN6Player7addCashEii>
  32223e:	4b45      	ldr	r3, [pc, #276]	(322354 <_ZN4Item3addEv+0x17c>)
  322240:	58e3      	ldr	r3, [r4, r3]
  322242:	6818      	ldr	r0, [r3, #0]
  322244:	5fa9      	ldrsh	r1, [r5, r6]
  322246:	f7ab f9ab 	bl	2cd5a0 <_ZN18AchievementManager17recordDroppedCashEi>
  32224a:	e7db      	b.n	322204 <_ZN4Item3addEv+0x2c>
  32224c:	4b3f      	ldr	r3, [pc, #252]	(32234c <_ZN4Item3addEv+0x174>)
  32224e:	58e3      	ldr	r3, [r4, r3]
  322250:	6818      	ldr	r0, [r3, #0]
  322252:	2360      	movs	r3, #96
  322254:	5ee9      	ldrsh	r1, [r5, r3]
  322256:	f006 f819 	bl	32828c <_ZN6Player8addArmorEi>
  32225a:	4b3e      	ldr	r3, [pc, #248]	(322354 <_ZN4Item3addEv+0x17c>)
  32225c:	1c29      	adds	r1, r5, #0
  32225e:	58e3      	ldr	r3, [r4, r3]
  322260:	6818      	ldr	r0, [r3, #0]
  322262:	f7ab f96f 	bl	2cd544 <_ZN18AchievementManager11recordArmorERK4Item>
  322266:	e7cd      	b.n	322204 <_ZN4Item3addEv+0x2c>
  322268:	4b38      	ldr	r3, [pc, #224]	(32234c <_ZN4Item3addEv+0x174>)
  32226a:	58e3      	ldr	r3, [r4, r3]
  32226c:	6818      	ldr	r0, [r3, #0]
  32226e:	2360      	movs	r3, #96
  322270:	5ee9      	ldrsh	r1, [r5, r3]
  322272:	f006 f843 	bl	3282fc <_ZN6Player9addHealthEi>
  322276:	4b37      	ldr	r3, [pc, #220]	(322354 <_ZN4Item3addEv+0x17c>)
  322278:	1c29      	adds	r1, r5, #0
  32227a:	58e3      	ldr	r3, [r4, r3]
  32227c:	6818      	ldr	r0, [r3, #0]
  32227e:	f7ab f971 	bl	2cd564 <_ZN18AchievementManager16recordHealthPackERK4Item>
  322282:	e7bf      	b.n	322204 <_ZN4Item3addEv+0x2c>
  322284:	4b33      	ldr	r3, [pc, #204]	(322354 <_ZN4Item3addEv+0x17c>)
  322286:	1c29      	adds	r1, r5, #0
  322288:	58e3      	ldr	r3, [r4, r3]
  32228a:	6818      	ldr	r0, [r3, #0]
  32228c:	f7ab f840 	bl	2cd310 <_ZN18AchievementManager20recordCarCollectibleERK4Item>
  322290:	e7b8      	b.n	322204 <_ZN4Item3addEv+0x2c>
  322292:	4b30      	ldr	r3, [pc, #192]	(322354 <_ZN4Item3addEv+0x17c>)
  322294:	1c29      	adds	r1, r5, #0
  322296:	58e3      	ldr	r3, [r4, r3]
  322298:	6818      	ldr	r0, [r3, #0]
  32229a:	f7ab f82d 	bl	2cd2f8 <_ZN18AchievementManager21recordBoatCollectibleERK4Item>
  32229e:	e7b1      	b.n	322204 <_ZN4Item3addEv+0x2c>
  3222a0:	f766 f9bc 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  3222a4:	1c07      	adds	r7, r0, #0
  3222a6:	f766 f9b9 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  3222aa:	2660      	movs	r6, #96
  3222ac:	5fab      	ldrsh	r3, [r5, r6]
  3222ae:	6841      	ldr	r1, [r0, #4]
  3222b0:	1c38      	adds	r0, r7, #0
  3222b2:	1ac9      	subs	r1, r1, r3
  3222b4:	f7a7 fdf2 	bl	2c9e9c <_ZN18WantedLevelManager16forceWantedLevelEi>
  3222b8:	4b26      	ldr	r3, [pc, #152]	(322354 <_ZN4Item3addEv+0x17c>)
  3222ba:	5fa9      	ldrsh	r1, [r5, r6]
  3222bc:	58e3      	ldr	r3, [r4, r3]
  3222be:	6818      	ldr	r0, [r3, #0]
  3222c0:	f7ab f906 	bl	2cd4d0 <_ZN18AchievementManager19recordBadgesEscapedEi>
  3222c4:	e79e      	b.n	322204 <_ZN4Item3addEv+0x2c>
  3222c6:	2103      	movs	r1, #3
  3222c8:	f7ff ff0c 	bl	3220e4 <_ZN4Item9addWeaponEi>
  3222cc:	2360      	movs	r3, #96
  3222ce:	5eea      	ldrsh	r2, [r5, r3]
  3222d0:	1c28      	adds	r0, r5, #0
  3222d2:	2100      	movs	r1, #0
  3222d4:	f7ff ff52 	bl	32217c <_ZN4Item7addAmmoEii>
  3222d8:	e794      	b.n	322204 <_ZN4Item3addEv+0x2c>
  3222da:	2102      	movs	r1, #2
  3222dc:	f7ff ff02 	bl	3220e4 <_ZN4Item9addWeaponEi>
  3222e0:	2360      	movs	r3, #96
  3222e2:	5eea      	ldrsh	r2, [r5, r3]
  3222e4:	2101      	movs	r1, #1
  3222e6:	1c28      	adds	r0, r5, #0
  3222e8:	4249      	negs	r1, r1
  3222ea:	f7ff ff47 	bl	32217c <_ZN4Item7addAmmoEii>
  3222ee:	e789      	b.n	322204 <_ZN4Item3addEv+0x2c>
  3222f0:	210a      	movs	r1, #10
  3222f2:	e77f      	b.n	3221f4 <_ZN4Item3addEv+0x1c>
  3222f4:	210c      	movs	r1, #12
  3222f6:	f7ff fef5 	bl	3220e4 <_ZN4Item9addWeaponEi>
  3222fa:	2360      	movs	r3, #96
  3222fc:	5eea      	ldrsh	r2, [r5, r3]
  3222fe:	1c28      	adds	r0, r5, #0
  322300:	2106      	movs	r1, #6
  322302:	f7ff ff3b 	bl	32217c <_ZN4Item7addAmmoEii>
  322306:	e77d      	b.n	322204 <_ZN4Item3addEv+0x2c>
  322308:	210d      	movs	r1, #13
  32230a:	f7ff feeb 	bl	3220e4 <_ZN4Item9addWeaponEi>
  32230e:	2360      	movs	r3, #96
  322310:	5eea      	ldrsh	r2, [r5, r3]
  322312:	1c28      	adds	r0, r5, #0
  322314:	2107      	movs	r1, #7
  322316:	f7ff ff31 	bl	32217c <_ZN4Item7addAmmoEii>
  32231a:	e773      	b.n	322204 <_ZN4Item3addEv+0x2c>
  32231c:	2106      	movs	r1, #6
  32231e:	f7ff fee1 	bl	3220e4 <_ZN4Item9addWeaponEi>
  322322:	2360      	movs	r3, #96
  322324:	5eea      	ldrsh	r2, [r5, r3]
  322326:	1c28      	adds	r0, r5, #0
  322328:	2103      	movs	r1, #3
  32232a:	f7ff ff27 	bl	32217c <_ZN4Item7addAmmoEii>
  32232e:	e769      	b.n	322204 <_ZN4Item3addEv+0x2c>
  322330:	2107      	movs	r1, #7
  322332:	f7ff fed7 	bl	3220e4 <_ZN4Item9addWeaponEi>
  322336:	2360      	movs	r3, #96
  322338:	5eea      	ldrsh	r2, [r5, r3]
  32233a:	1c28      	adds	r0, r5, #0
  32233c:	2104      	movs	r1, #4
  32233e:	f7ff ff1d 	bl	32217c <_ZN4Item7addAmmoEii>
  322342:	e75f      	b.n	322204 <_ZN4Item3addEv+0x2c>
  322344:	003519a4 	.word	0x003519a4
  322348:	fff49e28 	.word	0xfff49e28
  32234c:	00002844 	.word	0x00002844
  322350:	00000bb8 	.word	0x00000bb8
  322354:	00000950 	.word	0x00000950
