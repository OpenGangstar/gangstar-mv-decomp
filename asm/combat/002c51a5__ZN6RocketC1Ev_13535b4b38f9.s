/* _ZN6RocketC1Ev
 * Rocket::Rocket()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60278
 * Address: 0x002c51a5  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Rocket
 * Source file candidate: Rocket.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60278
 * Status: analysis listing
 */

002c51a4 <_ZN6RocketC1Ev>:
  2c51a4:	b570      	push	{r4, r5, r6, lr}
  2c51a6:	4d0f      	ldr	r5, [pc, #60]	(2c51e4 <_ZN6RocketC1Ev+0x40>)
  2c51a8:	1c04      	adds	r4, r0, #0
  2c51aa:	f7da fa33 	bl	29f614 <_ZN11LevelObjectC2Ev>
  2c51ae:	4b0e      	ldr	r3, [pc, #56]	(2c51e8 <_ZN6RocketC1Ev+0x44>)
  2c51b0:	447d      	add	r5, pc
  2c51b2:	2258      	movs	r2, #88
  2c51b4:	58eb      	ldr	r3, [r5, r3]
  2c51b6:	2000      	movs	r0, #0
  2c51b8:	3308      	adds	r3, #8
  2c51ba:	6023      	str	r3, [r4, #0]
  2c51bc:	2300      	movs	r3, #0
  2c51be:	54a3      	strb	r3, [r4, r2]
  2c51c0:	2259      	movs	r2, #89
  2c51c2:	62e3      	str	r3, [r4, #44]
  2c51c4:	6323      	str	r3, [r4, #48]
  2c51c6:	6363      	str	r3, [r4, #52]
  2c51c8:	6523      	str	r3, [r4, #80]
  2c51ca:	6563      	str	r3, [r4, #84]
  2c51cc:	54a3      	strb	r3, [r4, r2]
  2c51ce:	2300      	movs	r3, #0
  2c51d0:	65e3      	str	r3, [r4, #92]
  2c51d2:	6623      	str	r3, [r4, #96]
  2c51d4:	6663      	str	r3, [r4, #100]
  2c51d6:	66a3      	str	r3, [r4, #104]
  2c51d8:	66e3      	str	r3, [r4, #108]
  2c51da:	6723      	str	r3, [r4, #112]
  2c51dc:	f7fe fc5e 	bl	2c3a9c <_ZN9Explosion13loadExplosionEi>
  2c51e0:	1c20      	adds	r0, r4, #0
  2c51e2:	bd70      	pop	{r4, r5, r6, pc}
  2c51e4:	003ae9d4 	.word	0x003ae9d4
  2c51e8:	00001164 	.word	0x00001164
