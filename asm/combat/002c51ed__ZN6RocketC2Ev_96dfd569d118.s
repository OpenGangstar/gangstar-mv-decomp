/* _ZN6RocketC2Ev
 * Rocket::Rocket()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66322
 * Address: 0x002c51ed  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Rocket
 * Source file candidate: Rocket.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66322
 * Status: analysis listing
 */

002c51ec <_ZN6RocketC2Ev>:
  2c51ec:	b570      	push	{r4, r5, r6, lr}
  2c51ee:	4d0f      	ldr	r5, [pc, #60]	(2c522c <_ZN6RocketC2Ev+0x40>)
  2c51f0:	1c04      	adds	r4, r0, #0
  2c51f2:	f7da fa0f 	bl	29f614 <_ZN11LevelObjectC2Ev>
  2c51f6:	4b0e      	ldr	r3, [pc, #56]	(2c5230 <_ZN6RocketC2Ev+0x44>)
  2c51f8:	447d      	add	r5, pc
  2c51fa:	2258      	movs	r2, #88
  2c51fc:	58eb      	ldr	r3, [r5, r3]
  2c51fe:	2000      	movs	r0, #0
  2c5200:	3308      	adds	r3, #8
  2c5202:	6023      	str	r3, [r4, #0]
  2c5204:	2300      	movs	r3, #0
  2c5206:	54a3      	strb	r3, [r4, r2]
  2c5208:	2259      	movs	r2, #89
  2c520a:	62e3      	str	r3, [r4, #44]
  2c520c:	6323      	str	r3, [r4, #48]
  2c520e:	6363      	str	r3, [r4, #52]
  2c5210:	6523      	str	r3, [r4, #80]
  2c5212:	6563      	str	r3, [r4, #84]
  2c5214:	54a3      	strb	r3, [r4, r2]
  2c5216:	2300      	movs	r3, #0
  2c5218:	65e3      	str	r3, [r4, #92]
  2c521a:	6623      	str	r3, [r4, #96]
  2c521c:	6663      	str	r3, [r4, #100]
  2c521e:	66a3      	str	r3, [r4, #104]
  2c5220:	66e3      	str	r3, [r4, #108]
  2c5222:	6723      	str	r3, [r4, #112]
  2c5224:	f7fe fc3a 	bl	2c3a9c <_ZN9Explosion13loadExplosionEi>
  2c5228:	1c20      	adds	r0, r4, #0
  2c522a:	bd70      	pop	{r4, r5, r6, pc}
  2c522c:	003ae98c 	.word	0x003ae98c
  2c5230:	00001164 	.word	0x00001164
