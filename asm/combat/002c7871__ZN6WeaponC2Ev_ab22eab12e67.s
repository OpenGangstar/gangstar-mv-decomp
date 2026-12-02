/* _ZN6WeaponC2Ev
 * Weapon::Weapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61856
 * Address: 0x002c7871  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61856
 * Status: analysis listing
 */

002c7870 <_ZN6WeaponC2Ev>:
  2c7870:	b570      	push	{r4, r5, r6, lr}
  2c7872:	4d12      	ldr	r5, [pc, #72]	(2c78bc <_ZN6WeaponC2Ev+0x4c>)
  2c7874:	1c04      	adds	r4, r0, #0
  2c7876:	f7d7 fecd 	bl	29f614 <_ZN11LevelObjectC2Ev>
  2c787a:	4b11      	ldr	r3, [pc, #68]	(2c78c0 <_ZN6WeaponC2Ev+0x50>)
  2c787c:	447d      	add	r5, pc
  2c787e:	2280      	movs	r2, #128
  2c7880:	58eb      	ldr	r3, [r5, r3]
  2c7882:	2188      	movs	r1, #136
  2c7884:	1c20      	adds	r0, r4, #0
  2c7886:	3308      	adds	r3, #8
  2c7888:	6023      	str	r3, [r4, #0]
  2c788a:	2300      	movs	r3, #0
  2c788c:	50a3      	str	r3, [r4, r2]
  2c788e:	2284      	movs	r2, #132
  2c7890:	50a3      	str	r3, [r4, r2]
  2c7892:	2202      	movs	r2, #2
  2c7894:	4252      	negs	r2, r2
  2c7896:	5062      	str	r2, [r4, r1]
  2c7898:	228c      	movs	r2, #140
  2c789a:	50a3      	str	r3, [r4, r2]
  2c789c:	2294      	movs	r2, #148
  2c789e:	50a3      	str	r3, [r4, r2]
  2c78a0:	2298      	movs	r2, #152
  2c78a2:	50a3      	str	r3, [r4, r2]
  2c78a4:	2101      	movs	r1, #1
  2c78a6:	22a1      	movs	r2, #161
  2c78a8:	54a1      	strb	r1, [r4, r2]
  2c78aa:	22a3      	movs	r2, #163
  2c78ac:	66a3      	str	r3, [r4, #104]
  2c78ae:	66e3      	str	r3, [r4, #108]
  2c78b0:	6723      	str	r3, [r4, #112]
  2c78b2:	6763      	str	r3, [r4, #116]
  2c78b4:	67a3      	str	r3, [r4, #120]
  2c78b6:	67e3      	str	r3, [r4, #124]
  2c78b8:	54a3      	strb	r3, [r4, r2]
  2c78ba:	bd70      	pop	{r4, r5, r6, pc}
  2c78bc:	003ac308 	.word	0x003ac308
  2c78c0:	00003218 	.word	0x00003218
