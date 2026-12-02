/* _ZN9Character10teleportToEPK11LevelObject
 * Character::teleportTo(LevelObject const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67192
 * Address: 0x00319079  Size: 0xfc
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67192
 * Status: analysis listing
 */

00319078 <_ZN9Character10teleportToEPK11LevelObject>:
  319078:	b5f0      	push	{r4, r5, r6, r7, lr}
  31907a:	4647      	mov	r7, r8
  31907c:	b480      	push	{r7}
  31907e:	b08a      	sub	sp, #40
  319080:	1c04      	adds	r4, r0, #0
  319082:	1c0d      	adds	r5, r1, #0
  319084:	f775 fb64 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  319088:	2800      	cmp	r0, #0
  31908a:	d130      	bne.n	3190ee <_ZN9Character10teleportToEPK11LevelObject+0x76>
  31908c:	6926      	ldr	r6, [r4, #16]
  31908e:	239c      	movs	r3, #156
  319090:	1c28      	adds	r0, r5, #0
  319092:	6832      	ldr	r2, [r6, #0]
  319094:	58d7      	ldr	r7, [r2, r3]
  319096:	682b      	ldr	r3, [r5, #0]
  319098:	6e1b      	ldr	r3, [r3, #96]
  31909a:	4798      	blx	r3
  31909c:	1c01      	adds	r1, r0, #0
  31909e:	1c30      	adds	r0, r6, #0
  3190a0:	47b8      	blx	r7
  3190a2:	6823      	ldr	r3, [r4, #0]
  3190a4:	ae07      	add	r6, sp, #28
  3190a6:	1c30      	adds	r0, r6, #0
  3190a8:	6edf      	ldr	r7, [r3, #108]
  3190aa:	682b      	ldr	r3, [r5, #0]
  3190ac:	1c29      	adds	r1, r5, #0
  3190ae:	6ddb      	ldr	r3, [r3, #92]
  3190b0:	4798      	blx	r3
  3190b2:	1c31      	adds	r1, r6, #0
  3190b4:	1c20      	adds	r0, r4, #0
  3190b6:	47b8      	blx	r7
  3190b8:	682b      	ldr	r3, [r5, #0]
  3190ba:	1c28      	adds	r0, r5, #0
  3190bc:	69a7      	ldr	r7, [r4, #24]
  3190be:	6d5b      	ldr	r3, [r3, #84]
  3190c0:	4798      	blx	r3
  3190c2:	682b      	ldr	r3, [r5, #0]
  3190c4:	4680      	mov	r8, r0
  3190c6:	1c28      	adds	r0, r5, #0
  3190c8:	6d9b      	ldr	r3, [r3, #88]
  3190ca:	4798      	blx	r3
  3190cc:	6823      	ldr	r3, [r4, #0]
  3190ce:	ad04      	add	r5, sp, #16
  3190d0:	1c06      	adds	r6, r0, #0
  3190d2:	1c21      	adds	r1, r4, #0
  3190d4:	1c28      	adds	r0, r5, #0
  3190d6:	6ddb      	ldr	r3, [r3, #92]
  3190d8:	4798      	blx	r3
  3190da:	1c38      	adds	r0, r7, #0
  3190dc:	4641      	mov	r1, r8
  3190de:	1c32      	adds	r2, r6, #0
  3190e0:	1c2b      	adds	r3, r5, #0
  3190e2:	f796 fd1f 	bl	2afb24 <_ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE>
  3190e6:	b00a      	add	sp, #40
  3190e8:	bc04      	pop	{r2}
  3190ea:	4690      	mov	r8, r2
  3190ec:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3190ee:	6823      	ldr	r3, [r4, #0]
  3190f0:	2686      	movs	r6, #134
  3190f2:	0076      	lsls	r6, r6, #1
  3190f4:	599b      	ldr	r3, [r3, r6]
  3190f6:	1c20      	adds	r0, r4, #0
  3190f8:	4798      	blx	r3
  3190fa:	2800      	cmp	r0, #0
  3190fc:	d007      	beq.n	31910e <_ZN9Character10teleportToEPK11LevelObject+0x96>
  3190fe:	6823      	ldr	r3, [r4, #0]
  319100:	1c20      	adds	r0, r4, #0
  319102:	599b      	ldr	r3, [r3, r6]
  319104:	4798      	blx	r3
  319106:	6802      	ldr	r2, [r0, #0]
  319108:	23a4      	movs	r3, #164
  31910a:	58d3      	ldr	r3, [r2, r3]
  31910c:	4798      	blx	r3
  31910e:	2106      	movs	r1, #6
  319110:	6822      	ldr	r2, [r4, #0]
  319112:	9100      	str	r1, [sp, #0]
  319114:	217d      	movs	r1, #125
  319116:	9101      	str	r1, [sp, #4]
  319118:	23c4      	movs	r3, #196
  31911a:	2100      	movs	r1, #0
  31911c:	9102      	str	r1, [sp, #8]
  31911e:	005b      	lsls	r3, r3, #1
  319120:	58d6      	ldr	r6, [r2, r3]
  319122:	22fe      	movs	r2, #254
  319124:	0592      	lsls	r2, r2, #22
  319126:	2153      	movs	r1, #83
  319128:	2300      	movs	r3, #0
  31912a:	1c20      	adds	r0, r4, #0
  31912c:	47b0      	blx	r6
  31912e:	f769 f96b 	bl	282408 <_ZN11Application11GetInstanceEv>
  319132:	4b0f      	ldr	r3, [pc, #60]	(319170 <_ZN9Character10teleportToEPK11LevelObject+0xf8>)
  319134:	58c6      	ldr	r6, [r0, r3]
  319136:	f7ef fe27 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  31913a:	f7ed fe0d 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  31913e:	2301      	movs	r3, #1
  319140:	1c01      	adds	r1, r0, #0
  319142:	4059      	eors	r1, r3
  319144:	0609      	lsls	r1, r1, #24
  319146:	0e09      	lsrs	r1, r1, #24
  319148:	1c30      	adds	r0, r6, #0
  31914a:	f7a8 f8c9 	bl	2c12e0 <_ZN15CControlManager11exitVehicleEb>
  31914e:	6822      	ldr	r2, [r4, #0]
  319150:	239e      	movs	r3, #158
  319152:	005b      	lsls	r3, r3, #1
  319154:	58d3      	ldr	r3, [r2, r3]
  319156:	1c20      	adds	r0, r4, #0
  319158:	4798      	blx	r3
  31915a:	f7ac fa59 	bl	2c5610 <_ZN6Weapon4showEv>
  31915e:	6822      	ldr	r2, [r4, #0]
  319160:	2384      	movs	r3, #132
  319162:	005b      	lsls	r3, r3, #1
  319164:	58d3      	ldr	r3, [r2, r3]
  319166:	1c20      	adds	r0, r4, #0
  319168:	2100      	movs	r1, #0
  31916a:	4798      	blx	r3
  31916c:	e78e      	b.n	31908c <_ZN9Character10teleportToEPK11LevelObject+0x14>
  31916e:	46c0      	nop			(mov r8, r8)
  319170:	000179e4 	.word	0x000179e4
