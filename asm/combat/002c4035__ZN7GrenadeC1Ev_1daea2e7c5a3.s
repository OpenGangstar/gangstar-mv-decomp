/* _ZN7GrenadeC1Ev
 * Grenade::Grenade()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67336
 * Address: 0x002c4035  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Grenade
 * Source file candidate: Grenade.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67336
 * Status: analysis listing
 */

002c4034 <_ZN7GrenadeC1Ev>:
  2c4034:	b570      	push	{r4, r5, r6, lr}
  2c4036:	4d22      	ldr	r5, [pc, #136]	(2c40c0 <_ZN7GrenadeC1Ev+0x8c>)
  2c4038:	1c04      	adds	r4, r0, #0
  2c403a:	f7db faeb 	bl	29f614 <_ZN11LevelObjectC2Ev>
  2c403e:	4b21      	ldr	r3, [pc, #132]	(2c40c4 <_ZN7GrenadeC1Ev+0x90>)
  2c4040:	447d      	add	r5, pc
  2c4042:	2260      	movs	r2, #96
  2c4044:	58eb      	ldr	r3, [r5, r3]
  2c4046:	2000      	movs	r0, #0
  2c4048:	3308      	adds	r3, #8
  2c404a:	6023      	str	r3, [r4, #0]
  2c404c:	2300      	movs	r3, #0
  2c404e:	54a3      	strb	r3, [r4, r2]
  2c4050:	2261      	movs	r2, #97
  2c4052:	54a3      	strb	r3, [r4, r2]
  2c4054:	2262      	movs	r2, #98
  2c4056:	54a3      	strb	r3, [r4, r2]
  2c4058:	62e3      	str	r3, [r4, #44]
  2c405a:	6323      	str	r3, [r4, #48]
  2c405c:	6363      	str	r3, [r4, #52]
  2c405e:	6523      	str	r3, [r4, #80]
  2c4060:	6563      	str	r3, [r4, #84]
  2c4062:	65a3      	str	r3, [r4, #88]
  2c4064:	65e3      	str	r3, [r4, #92]
  2c4066:	2280      	movs	r2, #128
  2c4068:	2300      	movs	r3, #0
  2c406a:	50a3      	str	r3, [r4, r2]
  2c406c:	2284      	movs	r2, #132
  2c406e:	50a3      	str	r3, [r4, r2]
  2c4070:	2288      	movs	r2, #136
  2c4072:	50a3      	str	r3, [r4, r2]
  2c4074:	228c      	movs	r2, #140
  2c4076:	50a3      	str	r3, [r4, r2]
  2c4078:	2290      	movs	r2, #144
  2c407a:	50a3      	str	r3, [r4, r2]
  2c407c:	2294      	movs	r2, #148
  2c407e:	50a3      	str	r3, [r4, r2]
  2c4080:	2298      	movs	r2, #152
  2c4082:	50a3      	str	r3, [r4, r2]
  2c4084:	229c      	movs	r2, #156
  2c4086:	50a3      	str	r3, [r4, r2]
  2c4088:	22a0      	movs	r2, #160
  2c408a:	50a3      	str	r3, [r4, r2]
  2c408c:	22a4      	movs	r2, #164
  2c408e:	50a3      	str	r3, [r4, r2]
  2c4090:	22a8      	movs	r2, #168
  2c4092:	50a3      	str	r3, [r4, r2]
  2c4094:	22ac      	movs	r2, #172
  2c4096:	50a3      	str	r3, [r4, r2]
  2c4098:	22b0      	movs	r2, #176
  2c409a:	50a3      	str	r3, [r4, r2]
  2c409c:	22b4      	movs	r2, #180
  2c409e:	50a3      	str	r3, [r4, r2]
  2c40a0:	22b8      	movs	r2, #184
  2c40a2:	6663      	str	r3, [r4, #100]
  2c40a4:	66a3      	str	r3, [r4, #104]
  2c40a6:	66e3      	str	r3, [r4, #108]
  2c40a8:	6723      	str	r3, [r4, #112]
  2c40aa:	6763      	str	r3, [r4, #116]
  2c40ac:	67a3      	str	r3, [r4, #120]
  2c40ae:	67e3      	str	r3, [r4, #124]
  2c40b0:	50a3      	str	r3, [r4, r2]
  2c40b2:	4a05      	ldr	r2, [pc, #20]	(2c40c8 <_ZN7GrenadeC1Ev+0x94>)
  2c40b4:	23bc      	movs	r3, #188
  2c40b6:	50e2      	str	r2, [r4, r3]
  2c40b8:	f7ff fcf0 	bl	2c3a9c <_ZN9Explosion13loadExplosionEi>
  2c40bc:	1c20      	adds	r0, r4, #0
  2c40be:	bd70      	pop	{r4, r5, r6, pc}
  2c40c0:	003afb44 	.word	0x003afb44
  2c40c4:	0000337c 	.word	0x0000337c
  2c40c8:	43960000 	.word	0x43960000
