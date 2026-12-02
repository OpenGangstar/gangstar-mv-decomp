/* _ZN7GrenadeC2Ev
 * Grenade::Grenade()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47771
 * Address: 0x002c40cd  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Grenade
 * Source file candidate: Grenade.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47771
 * Status: analysis listing
 */

002c40cc <_ZN7GrenadeC2Ev>:
  2c40cc:	b570      	push	{r4, r5, r6, lr}
  2c40ce:	4d22      	ldr	r5, [pc, #136]	(2c4158 <_ZN7GrenadeC2Ev+0x8c>)
  2c40d0:	1c04      	adds	r4, r0, #0
  2c40d2:	f7db fa9f 	bl	29f614 <_ZN11LevelObjectC2Ev>
  2c40d6:	4b21      	ldr	r3, [pc, #132]	(2c415c <_ZN7GrenadeC2Ev+0x90>)
  2c40d8:	447d      	add	r5, pc
  2c40da:	2260      	movs	r2, #96
  2c40dc:	58eb      	ldr	r3, [r5, r3]
  2c40de:	2000      	movs	r0, #0
  2c40e0:	3308      	adds	r3, #8
  2c40e2:	6023      	str	r3, [r4, #0]
  2c40e4:	2300      	movs	r3, #0
  2c40e6:	54a3      	strb	r3, [r4, r2]
  2c40e8:	2261      	movs	r2, #97
  2c40ea:	54a3      	strb	r3, [r4, r2]
  2c40ec:	2262      	movs	r2, #98
  2c40ee:	54a3      	strb	r3, [r4, r2]
  2c40f0:	62e3      	str	r3, [r4, #44]
  2c40f2:	6323      	str	r3, [r4, #48]
  2c40f4:	6363      	str	r3, [r4, #52]
  2c40f6:	6523      	str	r3, [r4, #80]
  2c40f8:	6563      	str	r3, [r4, #84]
  2c40fa:	65a3      	str	r3, [r4, #88]
  2c40fc:	65e3      	str	r3, [r4, #92]
  2c40fe:	2280      	movs	r2, #128
  2c4100:	2300      	movs	r3, #0
  2c4102:	50a3      	str	r3, [r4, r2]
  2c4104:	2284      	movs	r2, #132
  2c4106:	50a3      	str	r3, [r4, r2]
  2c4108:	2288      	movs	r2, #136
  2c410a:	50a3      	str	r3, [r4, r2]
  2c410c:	228c      	movs	r2, #140
  2c410e:	50a3      	str	r3, [r4, r2]
  2c4110:	2290      	movs	r2, #144
  2c4112:	50a3      	str	r3, [r4, r2]
  2c4114:	2294      	movs	r2, #148
  2c4116:	50a3      	str	r3, [r4, r2]
  2c4118:	2298      	movs	r2, #152
  2c411a:	50a3      	str	r3, [r4, r2]
  2c411c:	229c      	movs	r2, #156
  2c411e:	50a3      	str	r3, [r4, r2]
  2c4120:	22a0      	movs	r2, #160
  2c4122:	50a3      	str	r3, [r4, r2]
  2c4124:	22a4      	movs	r2, #164
  2c4126:	50a3      	str	r3, [r4, r2]
  2c4128:	22a8      	movs	r2, #168
  2c412a:	50a3      	str	r3, [r4, r2]
  2c412c:	22ac      	movs	r2, #172
  2c412e:	50a3      	str	r3, [r4, r2]
  2c4130:	22b0      	movs	r2, #176
  2c4132:	50a3      	str	r3, [r4, r2]
  2c4134:	22b4      	movs	r2, #180
  2c4136:	50a3      	str	r3, [r4, r2]
  2c4138:	22b8      	movs	r2, #184
  2c413a:	6663      	str	r3, [r4, #100]
  2c413c:	66a3      	str	r3, [r4, #104]
  2c413e:	66e3      	str	r3, [r4, #108]
  2c4140:	6723      	str	r3, [r4, #112]
  2c4142:	6763      	str	r3, [r4, #116]
  2c4144:	67a3      	str	r3, [r4, #120]
  2c4146:	67e3      	str	r3, [r4, #124]
  2c4148:	50a3      	str	r3, [r4, r2]
  2c414a:	4a05      	ldr	r2, [pc, #20]	(2c4160 <_ZN7GrenadeC2Ev+0x94>)
  2c414c:	23bc      	movs	r3, #188
  2c414e:	50e2      	str	r2, [r4, r3]
  2c4150:	f7ff fca4 	bl	2c3a9c <_ZN9Explosion13loadExplosionEi>
  2c4154:	1c20      	adds	r0, r4, #0
  2c4156:	bd70      	pop	{r4, r5, r6, pc}
  2c4158:	003afaac 	.word	0x003afaac
  2c415c:	0000337c 	.word	0x0000337c
  2c4160:	43960000 	.word	0x43960000
