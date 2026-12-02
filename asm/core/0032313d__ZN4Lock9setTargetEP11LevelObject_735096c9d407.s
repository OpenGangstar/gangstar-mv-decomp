/* _ZN4Lock9setTargetEP11LevelObject
 * Lock::setTarget(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61747
 * Address: 0x0032313d  Size: 0xf8
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Lock
 * Source file candidate: Lock.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61747
 * Status: analysis listing
 */

0032313c <_ZN4Lock9setTargetEP11LevelObject>:
  32313c:	b530      	push	{r4, r5, lr}
  32313e:	1c04      	adds	r4, r0, #0
  323140:	b08d      	sub	sp, #52
  323142:	1c0d      	adds	r5, r1, #0
  323144:	6061      	str	r1, [r4, #4]
  323146:	2900      	cmp	r1, #0
  323148:	d051      	beq.n	3231ee <_ZN4Lock9setTargetEP11LevelObject+0xb2>
  32314a:	1c08      	adds	r0, r1, #0
  32314c:	f77a fb12 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  323150:	2800      	cmp	r0, #0
  323152:	d02a      	beq.n	3231aa <_ZN4Lock9setTargetEP11LevelObject+0x6e>
  323154:	68a0      	ldr	r0, [r4, #8]
  323156:	2394      	movs	r3, #148
  323158:	a909      	add	r1, sp, #36
  32315a:	6802      	ldr	r2, [r0, #0]
  32315c:	58d3      	ldr	r3, [r2, r3]
  32315e:	2280      	movs	r2, #128
  323160:	05d2      	lsls	r2, r2, #23
  323162:	604a      	str	r2, [r1, #4]
  323164:	608a      	str	r2, [r1, #8]
  323166:	9209      	str	r2, [sp, #36]
  323168:	4798      	blx	r3
  32316a:	6863      	ldr	r3, [r4, #4]
  32316c:	68a1      	ldr	r1, [r4, #8]
  32316e:	6918      	ldr	r0, [r3, #16]
  323170:	6803      	ldr	r3, [r0, #0]
  323172:	6ddb      	ldr	r3, [r3, #92]
  323174:	4798      	blx	r3
  323176:	68a0      	ldr	r0, [r4, #8]
  323178:	23a4      	movs	r3, #164
  32317a:	a906      	add	r1, sp, #24
  32317c:	6802      	ldr	r2, [r0, #0]
  32317e:	58d3      	ldr	r3, [r2, r3]
  323180:	2200      	movs	r2, #0
  323182:	9206      	str	r2, [sp, #24]
  323184:	604a      	str	r2, [r1, #4]
  323186:	4a29      	ldr	r2, [pc, #164]	(32322c <_ZN4Lock9setTargetEP11LevelObject+0xf0>)
  323188:	608a      	str	r2, [r1, #8]
  32318a:	4798      	blx	r3
  32318c:	f75f f93c 	bl	282408 <_ZN11Application11GetInstanceEv>
  323190:	4b27      	ldr	r3, [pc, #156]	(323230 <_ZN4Lock9setTargetEP11LevelObject+0xf4>)
  323192:	58c3      	ldr	r3, [r0, r3]
  323194:	6a18      	ldr	r0, [r3, #32]
  323196:	6803      	ldr	r3, [r0, #0]
  323198:	68db      	ldr	r3, [r3, #12]
  32319a:	4798      	blx	r3
  32319c:	2100      	movs	r1, #0
  32319e:	6020      	str	r0, [r4, #0]
  3231a0:	1c20      	adds	r0, r4, #0
  3231a2:	f7ff ff59 	bl	323058 <_ZN4Lock8setColorEb>
  3231a6:	b00d      	add	sp, #52
  3231a8:	bd30      	pop	{r4, r5, pc}
  3231aa:	6860      	ldr	r0, [r4, #4]
  3231ac:	f77a fb48 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  3231b0:	2800      	cmp	r0, #0
  3231b2:	d0eb      	beq.n	32318c <_ZN4Lock9setTargetEP11LevelObject+0x50>
  3231b4:	68a0      	ldr	r0, [r4, #8]
  3231b6:	2394      	movs	r3, #148
  3231b8:	a903      	add	r1, sp, #12
  3231ba:	6802      	ldr	r2, [r0, #0]
  3231bc:	58d3      	ldr	r3, [r2, r3]
  3231be:	22fe      	movs	r2, #254
  3231c0:	0592      	lsls	r2, r2, #22
  3231c2:	9203      	str	r2, [sp, #12]
  3231c4:	604a      	str	r2, [r1, #4]
  3231c6:	608a      	str	r2, [r1, #8]
  3231c8:	4798      	blx	r3
  3231ca:	23ba      	movs	r3, #186
  3231cc:	009b      	lsls	r3, r3, #2
  3231ce:	58e8      	ldr	r0, [r5, r3]
  3231d0:	68a1      	ldr	r1, [r4, #8]
  3231d2:	6803      	ldr	r3, [r0, #0]
  3231d4:	6ddb      	ldr	r3, [r3, #92]
  3231d6:	4798      	blx	r3
  3231d8:	68a0      	ldr	r0, [r4, #8]
  3231da:	23a4      	movs	r3, #164
  3231dc:	4669      	mov	r1, sp
  3231de:	6802      	ldr	r2, [r0, #0]
  3231e0:	58d3      	ldr	r3, [r2, r3]
  3231e2:	2200      	movs	r2, #0
  3231e4:	9200      	str	r2, [sp, #0]
  3231e6:	604a      	str	r2, [r1, #4]
  3231e8:	608a      	str	r2, [r1, #8]
  3231ea:	4798      	blx	r3
  3231ec:	e7ce      	b.n	32318c <_ZN4Lock9setTargetEP11LevelObject+0x50>
  3231ee:	6880      	ldr	r0, [r0, #8]
  3231f0:	238e      	movs	r3, #142
  3231f2:	005b      	lsls	r3, r3, #1
  3231f4:	58c3      	ldr	r3, [r0, r3]
  3231f6:	07da      	lsls	r2, r3, #31
  3231f8:	d5d5      	bpl.n	3231a6 <_ZN4Lock9setTargetEP11LevelObject+0x6a>
  3231fa:	6803      	ldr	r3, [r0, #0]
  3231fc:	2100      	movs	r1, #0
  3231fe:	6c9b      	ldr	r3, [r3, #72]
  323200:	4798      	blx	r3
  323202:	68a3      	ldr	r3, [r4, #8]
  323204:	681a      	ldr	r2, [r3, #0]
  323206:	3a0c      	subs	r2, #12
  323208:	6812      	ldr	r2, [r2, #0]
  32320a:	189b      	adds	r3, r3, r2
  32320c:	685a      	ldr	r2, [r3, #4]
  32320e:	3201      	adds	r2, #1
  323210:	605a      	str	r2, [r3, #4]
  323212:	68a0      	ldr	r0, [r4, #8]
  323214:	6803      	ldr	r3, [r0, #0]
  323216:	6e9b      	ldr	r3, [r3, #104]
  323218:	4798      	blx	r3
  32321a:	68a3      	ldr	r3, [r4, #8]
  32321c:	681a      	ldr	r2, [r3, #0]
  32321e:	3a0c      	subs	r2, #12
  323220:	6810      	ldr	r0, [r2, #0]
  323222:	1818      	adds	r0, r3, r0
  323224:	f75e ff62 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  323228:	e7bd      	b.n	3231a6 <_ZN4Lock9setTargetEP11LevelObject+0x6a>
  32322a:	46c0      	nop			(mov r8, r8)
  32322c:	42c80000 	.word	0x42c80000
  323230:	000179bc 	.word	0x000179bc
