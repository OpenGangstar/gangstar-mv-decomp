/* _ZN6WeaponC1Ev
 * Weapon::Weapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70262
 * Address: 0x002c781d  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70262
 * Status: analysis listing
 */

002c781c <_ZN6WeaponC1Ev>:
  2c781c:	b570      	push	{r4, r5, r6, lr}
  2c781e:	4d12      	ldr	r5, [pc, #72]	(2c7868 <_ZN6WeaponC1Ev+0x4c>)
  2c7820:	1c04      	adds	r4, r0, #0
  2c7822:	f7d7 fef7 	bl	29f614 <_ZN11LevelObjectC2Ev>
  2c7826:	4b11      	ldr	r3, [pc, #68]	(2c786c <_ZN6WeaponC1Ev+0x50>)
  2c7828:	447d      	add	r5, pc
  2c782a:	2280      	movs	r2, #128
  2c782c:	58eb      	ldr	r3, [r5, r3]
  2c782e:	2188      	movs	r1, #136
  2c7830:	1c20      	adds	r0, r4, #0
  2c7832:	3308      	adds	r3, #8
  2c7834:	6023      	str	r3, [r4, #0]
  2c7836:	2300      	movs	r3, #0
  2c7838:	50a3      	str	r3, [r4, r2]
  2c783a:	2284      	movs	r2, #132
  2c783c:	50a3      	str	r3, [r4, r2]
  2c783e:	2202      	movs	r2, #2
  2c7840:	4252      	negs	r2, r2
  2c7842:	5062      	str	r2, [r4, r1]
  2c7844:	228c      	movs	r2, #140
  2c7846:	50a3      	str	r3, [r4, r2]
  2c7848:	2294      	movs	r2, #148
  2c784a:	50a3      	str	r3, [r4, r2]
  2c784c:	2298      	movs	r2, #152
  2c784e:	50a3      	str	r3, [r4, r2]
  2c7850:	2101      	movs	r1, #1
  2c7852:	22a1      	movs	r2, #161
  2c7854:	54a1      	strb	r1, [r4, r2]
  2c7856:	22a3      	movs	r2, #163
  2c7858:	66a3      	str	r3, [r4, #104]
  2c785a:	66e3      	str	r3, [r4, #108]
  2c785c:	6723      	str	r3, [r4, #112]
  2c785e:	6763      	str	r3, [r4, #116]
  2c7860:	67a3      	str	r3, [r4, #120]
  2c7862:	67e3      	str	r3, [r4, #124]
  2c7864:	54a3      	strb	r3, [r4, r2]
  2c7866:	bd70      	pop	{r4, r5, r6, pc}
  2c7868:	003ac35c 	.word	0x003ac35c
  2c786c:	00003218 	.word	0x00003218
