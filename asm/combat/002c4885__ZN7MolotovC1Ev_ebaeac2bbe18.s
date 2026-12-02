/* _ZN7MolotovC1Ev
 * Molotov::Molotov()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50904
 * Address: 0x002c4885  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Molotov
 * Source file candidate: Molotov.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50904
 * Status: analysis listing
 */

002c4884 <_ZN7MolotovC1Ev>:
  2c4884:	b570      	push	{r4, r5, r6, lr}
  2c4886:	4d23      	ldr	r5, [pc, #140]	(2c4914 <_ZN7MolotovC1Ev+0x90>)
  2c4888:	1c04      	adds	r4, r0, #0
  2c488a:	f7da fec3 	bl	29f614 <_ZN11LevelObjectC2Ev>
  2c488e:	4b22      	ldr	r3, [pc, #136]	(2c4918 <_ZN7MolotovC1Ev+0x94>)
  2c4890:	447d      	add	r5, pc
  2c4892:	2264      	movs	r2, #100
  2c4894:	58eb      	ldr	r3, [r5, r3]
  2c4896:	2000      	movs	r0, #0
  2c4898:	3308      	adds	r3, #8
  2c489a:	6023      	str	r3, [r4, #0]
  2c489c:	2300      	movs	r3, #0
  2c489e:	54a3      	strb	r3, [r4, r2]
  2c48a0:	2265      	movs	r2, #101
  2c48a2:	54a3      	strb	r3, [r4, r2]
  2c48a4:	2266      	movs	r2, #102
  2c48a6:	54a3      	strb	r3, [r4, r2]
  2c48a8:	62e3      	str	r3, [r4, #44]
  2c48aa:	6323      	str	r3, [r4, #48]
  2c48ac:	6363      	str	r3, [r4, #52]
  2c48ae:	6523      	str	r3, [r4, #80]
  2c48b0:	6563      	str	r3, [r4, #84]
  2c48b2:	65a3      	str	r3, [r4, #88]
  2c48b4:	65e3      	str	r3, [r4, #92]
  2c48b6:	6623      	str	r3, [r4, #96]
  2c48b8:	2280      	movs	r2, #128
  2c48ba:	2300      	movs	r3, #0
  2c48bc:	50a3      	str	r3, [r4, r2]
  2c48be:	2284      	movs	r2, #132
  2c48c0:	50a3      	str	r3, [r4, r2]
  2c48c2:	2288      	movs	r2, #136
  2c48c4:	50a3      	str	r3, [r4, r2]
  2c48c6:	228c      	movs	r2, #140
  2c48c8:	50a3      	str	r3, [r4, r2]
  2c48ca:	2290      	movs	r2, #144
  2c48cc:	50a3      	str	r3, [r4, r2]
  2c48ce:	2294      	movs	r2, #148
  2c48d0:	50a3      	str	r3, [r4, r2]
  2c48d2:	2298      	movs	r2, #152
  2c48d4:	50a3      	str	r3, [r4, r2]
  2c48d6:	229c      	movs	r2, #156
  2c48d8:	50a3      	str	r3, [r4, r2]
  2c48da:	22a0      	movs	r2, #160
  2c48dc:	50a3      	str	r3, [r4, r2]
  2c48de:	22a4      	movs	r2, #164
  2c48e0:	50a3      	str	r3, [r4, r2]
  2c48e2:	22a8      	movs	r2, #168
  2c48e4:	50a3      	str	r3, [r4, r2]
  2c48e6:	22ac      	movs	r2, #172
  2c48e8:	50a3      	str	r3, [r4, r2]
  2c48ea:	22b0      	movs	r2, #176
  2c48ec:	50a3      	str	r3, [r4, r2]
  2c48ee:	22b4      	movs	r2, #180
  2c48f0:	50a3      	str	r3, [r4, r2]
  2c48f2:	22b8      	movs	r2, #184
  2c48f4:	66a3      	str	r3, [r4, #104]
  2c48f6:	66e3      	str	r3, [r4, #108]
  2c48f8:	6723      	str	r3, [r4, #112]
  2c48fa:	6763      	str	r3, [r4, #116]
  2c48fc:	67a3      	str	r3, [r4, #120]
  2c48fe:	67e3      	str	r3, [r4, #124]
  2c4900:	50a3      	str	r3, [r4, r2]
  2c4902:	22bc      	movs	r2, #188
  2c4904:	50a3      	str	r3, [r4, r2]
  2c4906:	4a05      	ldr	r2, [pc, #20]	(2c491c <_ZN7MolotovC1Ev+0x98>)
  2c4908:	23c0      	movs	r3, #192
  2c490a:	50e2      	str	r2, [r4, r3]
  2c490c:	f7ff f8c6 	bl	2c3a9c <_ZN9Explosion13loadExplosionEi>
  2c4910:	1c20      	adds	r0, r4, #0
  2c4912:	bd70      	pop	{r4, r5, r6, pc}
  2c4914:	003af2f4 	.word	0x003af2f4
  2c4918:	00002294 	.word	0x00002294
  2c491c:	43960000 	.word	0x43960000
