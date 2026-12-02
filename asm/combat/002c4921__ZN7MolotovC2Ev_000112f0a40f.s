/* _ZN7MolotovC2Ev
 * Molotov::Molotov()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72269
 * Address: 0x002c4921  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Molotov
 * Source file candidate: Molotov.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72269
 * Status: analysis listing
 */

002c4920 <_ZN7MolotovC2Ev>:
  2c4920:	b570      	push	{r4, r5, r6, lr}
  2c4922:	4d23      	ldr	r5, [pc, #140]	(2c49b0 <_ZN7MolotovC2Ev+0x90>)
  2c4924:	1c04      	adds	r4, r0, #0
  2c4926:	f7da fe75 	bl	29f614 <_ZN11LevelObjectC2Ev>
  2c492a:	4b22      	ldr	r3, [pc, #136]	(2c49b4 <_ZN7MolotovC2Ev+0x94>)
  2c492c:	447d      	add	r5, pc
  2c492e:	2264      	movs	r2, #100
  2c4930:	58eb      	ldr	r3, [r5, r3]
  2c4932:	2000      	movs	r0, #0
  2c4934:	3308      	adds	r3, #8
  2c4936:	6023      	str	r3, [r4, #0]
  2c4938:	2300      	movs	r3, #0
  2c493a:	54a3      	strb	r3, [r4, r2]
  2c493c:	2265      	movs	r2, #101
  2c493e:	54a3      	strb	r3, [r4, r2]
  2c4940:	2266      	movs	r2, #102
  2c4942:	54a3      	strb	r3, [r4, r2]
  2c4944:	62e3      	str	r3, [r4, #44]
  2c4946:	6323      	str	r3, [r4, #48]
  2c4948:	6363      	str	r3, [r4, #52]
  2c494a:	6523      	str	r3, [r4, #80]
  2c494c:	6563      	str	r3, [r4, #84]
  2c494e:	65a3      	str	r3, [r4, #88]
  2c4950:	65e3      	str	r3, [r4, #92]
  2c4952:	6623      	str	r3, [r4, #96]
  2c4954:	2280      	movs	r2, #128
  2c4956:	2300      	movs	r3, #0
  2c4958:	50a3      	str	r3, [r4, r2]
  2c495a:	2284      	movs	r2, #132
  2c495c:	50a3      	str	r3, [r4, r2]
  2c495e:	2288      	movs	r2, #136
  2c4960:	50a3      	str	r3, [r4, r2]
  2c4962:	228c      	movs	r2, #140
  2c4964:	50a3      	str	r3, [r4, r2]
  2c4966:	2290      	movs	r2, #144
  2c4968:	50a3      	str	r3, [r4, r2]
  2c496a:	2294      	movs	r2, #148
  2c496c:	50a3      	str	r3, [r4, r2]
  2c496e:	2298      	movs	r2, #152
  2c4970:	50a3      	str	r3, [r4, r2]
  2c4972:	229c      	movs	r2, #156
  2c4974:	50a3      	str	r3, [r4, r2]
  2c4976:	22a0      	movs	r2, #160
  2c4978:	50a3      	str	r3, [r4, r2]
  2c497a:	22a4      	movs	r2, #164
  2c497c:	50a3      	str	r3, [r4, r2]
  2c497e:	22a8      	movs	r2, #168
  2c4980:	50a3      	str	r3, [r4, r2]
  2c4982:	22ac      	movs	r2, #172
  2c4984:	50a3      	str	r3, [r4, r2]
  2c4986:	22b0      	movs	r2, #176
  2c4988:	50a3      	str	r3, [r4, r2]
  2c498a:	22b4      	movs	r2, #180
  2c498c:	50a3      	str	r3, [r4, r2]
  2c498e:	22b8      	movs	r2, #184
  2c4990:	66a3      	str	r3, [r4, #104]
  2c4992:	66e3      	str	r3, [r4, #108]
  2c4994:	6723      	str	r3, [r4, #112]
  2c4996:	6763      	str	r3, [r4, #116]
  2c4998:	67a3      	str	r3, [r4, #120]
  2c499a:	67e3      	str	r3, [r4, #124]
  2c499c:	50a3      	str	r3, [r4, r2]
  2c499e:	22bc      	movs	r2, #188
  2c49a0:	50a3      	str	r3, [r4, r2]
  2c49a2:	4a05      	ldr	r2, [pc, #20]	(2c49b8 <_ZN7MolotovC2Ev+0x98>)
  2c49a4:	23c0      	movs	r3, #192
  2c49a6:	50e2      	str	r2, [r4, r3]
  2c49a8:	f7ff f878 	bl	2c3a9c <_ZN9Explosion13loadExplosionEi>
  2c49ac:	1c20      	adds	r0, r4, #0
  2c49ae:	bd70      	pop	{r4, r5, r6, pc}
  2c49b0:	003af258 	.word	0x003af258
  2c49b4:	00002294 	.word	0x00002294
  2c49b8:	43960000 	.word	0x43960000
