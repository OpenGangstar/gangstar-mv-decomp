/* _ZN12GSBustedMenu6updateEP12StateMachine
 * GSBustedMenu::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61832
 * Address: 0x0029906d  Size: 0xe8
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBustedMenu
 * Source file candidate: GSBustedMenu.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61832
 * Status: analysis listing
 */

0029906c <_ZN12GSBustedMenu6updateEP12StateMachine>:
  29906c:	b5f0      	push	{r4, r5, r6, r7, lr}
  29906e:	4657      	mov	r7, sl
  299070:	4646      	mov	r6, r8
  299072:	b4c0      	push	{r6, r7}
  299074:	4c33      	ldr	r4, [pc, #204]	(299144 <_ZN12GSBustedMenu6updateEP12StateMachine+0xd8>)
  299076:	b083      	sub	sp, #12
  299078:	6886      	ldr	r6, [r0, #8]
  29907a:	447c      	add	r4, pc
  29907c:	1c05      	adds	r5, r0, #0
  29907e:	f0bc ff2d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  299082:	f0bb fc79 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  299086:	4286      	cmp	r6, r0
  299088:	da04      	bge.n	299094 <_ZN12GSBustedMenu6updateEP12StateMachine+0x28>
  29908a:	b003      	add	sp, #12
  29908c:	bc0c      	pop	{r2, r3}
  29908e:	4690      	mov	r8, r2
  299090:	469a      	mov	sl, r3
  299092:	bdf0      	pop	{r4, r5, r6, r7, pc}
  299094:	f0bc ff22 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  299098:	492b      	ldr	r1, [pc, #172]	(299148 <_ZN12GSBustedMenu6updateEP12StateMachine+0xdc>)
  29909a:	1861      	adds	r1, r4, r1
  29909c:	f0bc f942 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  2990a0:	f0bf fd52 	bl	358b48 <_ZNK5Menus7Confirm9ConfirmedEv>
  2990a4:	1e06      	subs	r6, r0, #0
  2990a6:	d138      	bne.n	29911a <_ZN12GSBustedMenu6updateEP12StateMachine+0xae>
  2990a8:	f7eb ff78 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2990ac:	215d      	movs	r1, #93
  2990ae:	2200      	movs	r2, #0
  2990b0:	2300      	movs	r3, #0
  2990b2:	9600      	str	r6, [sp, #0]
  2990b4:	4f25      	ldr	r7, [pc, #148]	(29914c <_ZN12GSBustedMenu6updateEP12StateMachine+0xe0>)
  2990b6:	f0d5 fc39 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2990ba:	4b25      	ldr	r3, [pc, #148]	(299150 <_ZN12GSBustedMenu6updateEP12StateMachine+0xe4>)
  2990bc:	59e5      	ldr	r5, [r4, r7]
  2990be:	2290      	movs	r2, #144
  2990c0:	58e3      	ldr	r3, [r4, r3]
  2990c2:	6828      	ldr	r0, [r5, #0]
  2990c4:	4690      	mov	r8, r2
  2990c6:	681b      	ldr	r3, [r3, #0]
  2990c8:	469a      	mov	sl, r3
  2990ca:	6803      	ldr	r3, [r0, #0]
  2990cc:	589b      	ldr	r3, [r3, r2]
  2990ce:	4798      	blx	r3
  2990d0:	1c01      	adds	r1, r0, #0
  2990d2:	4650      	mov	r0, sl
  2990d4:	f02e ffc8 	bl	2c8068 <_ZN13WeaponManager14lockAllWeaponsER11WeaponInfos>
  2990d8:	6828      	ldr	r0, [r5, #0]
  2990da:	4642      	mov	r2, r8
  2990dc:	6803      	ldr	r3, [r0, #0]
  2990de:	589b      	ldr	r3, [r3, r2]
  2990e0:	4798      	blx	r3
  2990e2:	2101      	movs	r1, #1
  2990e4:	1c02      	adds	r2, r0, #0
  2990e6:	2301      	movs	r3, #1
  2990e8:	4650      	mov	r0, sl
  2990ea:	f02e ff2d 	bl	2c7f48 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb>
  2990ee:	6828      	ldr	r0, [r5, #0]
  2990f0:	2101      	movs	r1, #1
  2990f2:	6803      	ldr	r3, [r0, #0]
  2990f4:	6f5b      	ldr	r3, [r3, #116]
  2990f6:	4798      	blx	r3
  2990f8:	6828      	ldr	r0, [r5, #0]
  2990fa:	23b0      	movs	r3, #176
  2990fc:	00db      	lsls	r3, r3, #3
  2990fe:	50c6      	str	r6, [r0, r3]
  299100:	2100      	movs	r1, #0
  299102:	f08f f8c3 	bl	32828c <_ZN6Player8addArmorEi>
  299106:	59e3      	ldr	r3, [r4, r7]
  299108:	6818      	ldr	r0, [r3, #0]
  29910a:	6803      	ldr	r3, [r0, #0]
  29910c:	6a1b      	ldr	r3, [r3, #32]
  29910e:	4798      	blx	r3
  299110:	f7eb ff62 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  299114:	f7f5 f8ae 	bl	28e274 <_ZN12StateMachine8popStateEv>
  299118:	e7b7      	b.n	29908a <_ZN12GSBustedMenu6updateEP12StateMachine+0x1e>
  29911a:	4f0c      	ldr	r7, [pc, #48]	(29914c <_ZN12GSBustedMenu6updateEP12StateMachine+0xe0>)
  29911c:	f7eb ff3e 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  299120:	2300      	movs	r3, #0
  299122:	2200      	movs	r2, #0
  299124:	2160      	movs	r1, #96
  299126:	9300      	str	r3, [sp, #0]
  299128:	f0d5 fc00 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  29912c:	59e6      	ldr	r6, [r4, r7]
  29912e:	6869      	ldr	r1, [r5, #4]
  299130:	6830      	ldr	r0, [r6, #0]
  299132:	f08f f8ff 	bl	328334 <_ZN6Player7subCashEi>
  299136:	6830      	ldr	r0, [r6, #0]
  299138:	2101      	movs	r1, #1
  29913a:	6803      	ldr	r3, [r0, #0]
  29913c:	6f5b      	ldr	r3, [r3, #116]
  29913e:	4798      	blx	r3
  299140:	e7e1      	b.n	299106 <_ZN12GSBustedMenu6updateEP12StateMachine+0x9a>
  299142:	46c0      	nop			(mov r8, r8)
  299144:	003dab0a 	.word	0x003dab0a
  299148:	fff44be0 	.word	0xfff44be0
  29914c:	00002844 	.word	0x00002844
  299150:	00001224 	.word	0x00001224
