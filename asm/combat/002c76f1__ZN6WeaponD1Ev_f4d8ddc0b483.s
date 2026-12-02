/* _ZN6WeaponD1Ev
 * Weapon::~Weapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52265
 * Address: 0x002c76f1  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52265
 * Status: analysis listing
 */

002c76f0 <_ZN6WeaponD1Ev>:
  2c76f0:	b570      	push	{r4, r5, r6, lr}
  2c76f2:	4b20      	ldr	r3, [pc, #128]	(2c7774 <_ZN6WeaponD1Ev+0x84>)
  2c76f4:	4a20      	ldr	r2, [pc, #128]	(2c7778 <_ZN6WeaponD1Ev+0x88>)
  2c76f6:	1c04      	adds	r4, r0, #0
  2c76f8:	447b      	add	r3, pc
  2c76fa:	589a      	ldr	r2, [r3, r2]
  2c76fc:	238c      	movs	r3, #140
  2c76fe:	3208      	adds	r2, #8
  2c7700:	6002      	str	r2, [r0, #0]
  2c7702:	58c0      	ldr	r0, [r0, r3]
  2c7704:	2800      	cmp	r0, #0
  2c7706:	d002      	beq.n	2c770e <_ZN6WeaponD1Ev+0x1e>
  2c7708:	6803      	ldr	r3, [r0, #0]
  2c770a:	6e9b      	ldr	r3, [r3, #104]
  2c770c:	4798      	blx	r3
  2c770e:	2398      	movs	r3, #152
  2c7710:	58e0      	ldr	r0, [r4, r3]
  2c7712:	2800      	cmp	r0, #0
  2c7714:	d002      	beq.n	2c771c <_ZN6WeaponD1Ev+0x2c>
  2c7716:	6803      	ldr	r3, [r0, #0]
  2c7718:	6e9b      	ldr	r3, [r3, #104]
  2c771a:	4798      	blx	r3
  2c771c:	2594      	movs	r5, #148
  2c771e:	5960      	ldr	r0, [r4, r5]
  2c7720:	2800      	cmp	r0, #0
  2c7722:	d005      	beq.n	2c7730 <_ZN6WeaponD1Ev+0x40>
  2c7724:	6803      	ldr	r3, [r0, #0]
  2c7726:	6e9b      	ldr	r3, [r3, #104]
  2c7728:	4798      	blx	r3
  2c772a:	5960      	ldr	r0, [r4, r5]
  2c772c:	f044 fcb2 	bl	30c094 <_Z12dropAllInOnePN6glitch5scene10ISceneNodeE>
  2c7730:	6fe0      	ldr	r0, [r4, #124]
  2c7732:	2800      	cmp	r0, #0
  2c7734:	d002      	beq.n	2c773c <_ZN6WeaponD1Ev+0x4c>
  2c7736:	6803      	ldr	r3, [r0, #0]
  2c7738:	691b      	ldr	r3, [r3, #16]
  2c773a:	4798      	blx	r3
  2c773c:	2300      	movs	r3, #0
  2c773e:	67e3      	str	r3, [r4, #124]
  2c7740:	2384      	movs	r3, #132
  2c7742:	58e0      	ldr	r0, [r4, r3]
  2c7744:	2800      	cmp	r0, #0
  2c7746:	d002      	beq.n	2c774e <_ZN6WeaponD1Ev+0x5e>
  2c7748:	6803      	ldr	r3, [r0, #0]
  2c774a:	691b      	ldr	r3, [r3, #16]
  2c774c:	4798      	blx	r3
  2c774e:	2384      	movs	r3, #132
  2c7750:	2200      	movs	r2, #0
  2c7752:	50e2      	str	r2, [r4, r3]
  2c7754:	2380      	movs	r3, #128
  2c7756:	58e0      	ldr	r0, [r4, r3]
  2c7758:	2800      	cmp	r0, #0
  2c775a:	d002      	beq.n	2c7762 <_ZN6WeaponD1Ev+0x72>
  2c775c:	6803      	ldr	r3, [r0, #0]
  2c775e:	691b      	ldr	r3, [r3, #16]
  2c7760:	4798      	blx	r3
  2c7762:	2200      	movs	r2, #0
  2c7764:	2380      	movs	r3, #128
  2c7766:	50e2      	str	r2, [r4, r3]
  2c7768:	1c20      	adds	r0, r4, #0
  2c776a:	f7da fddb 	bl	2a2324 <_ZN11LevelObjectD2Ev>
  2c776e:	1c20      	adds	r0, r4, #0
  2c7770:	bd70      	pop	{r4, r5, r6, pc}
  2c7772:	46c0      	nop			(mov r8, r8)
  2c7774:	003ac48c 	.word	0x003ac48c
  2c7778:	00003218 	.word	0x00003218
