/* _ZN6Player11applyDamageEiiP11LevelObject
 * Player::applyDamage(int, int, LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71906
 * Address: 0x00329105  Size: 0xe0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71906
 * Status: analysis listing
 */

00329104 <_ZN6Player11applyDamageEiiP11LevelObject>:
  329104:	b5f0      	push	{r4, r5, r6, r7, lr}
  329106:	4657      	mov	r7, sl
  329108:	464e      	mov	r6, r9
  32910a:	4645      	mov	r5, r8
  32910c:	b4e0      	push	{r5, r6, r7}
  32910e:	4c2e      	ldr	r4, [pc, #184]	(3291c8 <_ZN6Player11applyDamageEiiP11LevelObject+0xc4>)
  329110:	1c06      	adds	r6, r0, #0
  329112:	468a      	mov	sl, r1
  329114:	447c      	add	r4, pc
  329116:	4690      	mov	r8, r2
  329118:	1e1d      	subs	r5, r3, #0
  32911a:	d004      	beq.n	329126 <_ZN6Player11applyDamageEiiP11LevelObject+0x22>
  32911c:	1c28      	adds	r0, r5, #0
  32911e:	f7e3 f997 	bl	30c450 <_ZNK9Character8isPlayerEv>
  329122:	2800      	cmp	r0, #0
  329124:	d00f      	beq.n	329146 <_ZN6Player11applyDamageEiiP11LevelObject+0x42>
  329126:	1d37      	adds	r7, r6, #4
  329128:	1c38      	adds	r0, r7, #0
  32912a:	f7e3 f9a1 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  32912e:	2800      	cmp	r0, #0
  329130:	d127      	bne.n	329182 <_ZN6Player11applyDamageEiiP11LevelObject+0x7e>
  329132:	4b26      	ldr	r3, [pc, #152]	(3291cc <_ZN6Player11applyDamageEiiP11LevelObject+0xc8>)
  329134:	5cf3      	ldrb	r3, [r6, r3]
  329136:	2b00      	cmp	r3, #0
  329138:	d016      	beq.n	329168 <_ZN6Player11applyDamageEiiP11LevelObject+0x64>
  32913a:	2000      	movs	r0, #0
  32913c:	bc1c      	pop	{r2, r3, r4}
  32913e:	4690      	mov	r8, r2
  329140:	4699      	mov	r9, r3
  329142:	46a2      	mov	sl, r4
  329144:	bdf0      	pop	{r4, r5, r6, r7, pc}
  329146:	1c28      	adds	r0, r5, #0
  329148:	f774 fb7a 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  32914c:	2800      	cmp	r0, #0
  32914e:	d0ea      	beq.n	329126 <_ZN6Player11applyDamageEiiP11LevelObject+0x22>
  329150:	f79a fad4 	bl	2c36fc <_ZN15FactionsManager11getInstanceEv>
  329154:	4b1e      	ldr	r3, [pc, #120]	(3291d0 <_ZN6Player11applyDamageEiiP11LevelObject+0xcc>)
  329156:	58f1      	ldr	r1, [r6, r3]
  329158:	23b3      	movs	r3, #179
  32915a:	00db      	lsls	r3, r3, #3
  32915c:	58ea      	ldr	r2, [r5, r3]
  32915e:	f7f8 fe13 	bl	321d88 <_ZN15FactionsManager10isFriendlyEii>
  329162:	2800      	cmp	r0, #0
  329164:	d1e9      	bne.n	32913a <_ZN6Player11applyDamageEiiP11LevelObject+0x36>
  329166:	e7de      	b.n	329126 <_ZN6Player11applyDamageEiiP11LevelObject+0x22>
  329168:	4b1a      	ldr	r3, [pc, #104]	(3291d4 <_ZN6Player11applyDamageEiiP11LevelObject+0xd0>)
  32916a:	2100      	movs	r1, #0
  32916c:	58e3      	ldr	r3, [r4, r3]
  32916e:	6818      	ldr	r0, [r3, #0]
  329170:	f78c fd1e 	bl	2b5bb0 <_ZN11CHudManager13pokeHealthBarEb>
  329174:	1c38      	adds	r0, r7, #0
  329176:	4651      	mov	r1, sl
  329178:	4642      	mov	r2, r8
  32917a:	1c2b      	adds	r3, r5, #0
  32917c:	f7ed fb9a 	bl	3168b4 <_ZN9Character11applyDamageEiiP11LevelObject>
  329180:	e7dc      	b.n	32913c <_ZN6Player11applyDamageEiiP11LevelObject+0x38>
  329182:	4b14      	ldr	r3, [pc, #80]	(3291d4 <_ZN6Player11applyDamageEiiP11LevelObject+0xd0>)
  329184:	58e3      	ldr	r3, [r4, r3]
  329186:	6818      	ldr	r0, [r3, #0]
  329188:	f78c fb48 	bl	2b581c <_ZNK11CHudManager13isInSniperHudEv>
  32918c:	2800      	cmp	r0, #0
  32918e:	d0d0      	beq.n	329132 <_ZN6Player11applyDamageEiiP11LevelObject+0x2e>
  329190:	4643      	mov	r3, r8
  329192:	2b00      	cmp	r3, #0
  329194:	d104      	bne.n	3291a0 <_ZN6Player11applyDamageEiiP11LevelObject+0x9c>
  329196:	4b10      	ldr	r3, [pc, #64]	(3291d8 <_ZN6Player11applyDamageEiiP11LevelObject+0xd4>)
  329198:	4a10      	ldr	r2, [pc, #64]	(3291dc <_ZN6Player11applyDamageEiiP11LevelObject+0xd8>)
  32919a:	58e3      	ldr	r3, [r4, r3]
  32919c:	601a      	str	r2, [r3, #0]
  32919e:	e7c8      	b.n	329132 <_ZN6Player11applyDamageEiiP11LevelObject+0x2e>
  3291a0:	f759 f932 	bl	282408 <_ZN11Application11GetInstanceEv>
  3291a4:	4b0e      	ldr	r3, [pc, #56]	(3291e0 <_ZN6Player11applyDamageEiiP11LevelObject+0xdc>)
  3291a6:	58c3      	ldr	r3, [r0, r3]
  3291a8:	4699      	mov	r9, r3
  3291aa:	f7df fded 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  3291ae:	f7dd fdd3 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  3291b2:	2301      	movs	r3, #1
  3291b4:	1c01      	adds	r1, r0, #0
  3291b6:	4059      	eors	r1, r3
  3291b8:	0609      	lsls	r1, r1, #24
  3291ba:	0e09      	lsrs	r1, r1, #24
  3291bc:	4648      	mov	r0, r9
  3291be:	2200      	movs	r2, #0
  3291c0:	f798 f858 	bl	2c1274 <_ZN15CControlManager11exitSnipingEbb>
  3291c4:	e7b5      	b.n	329132 <_ZN6Player11applyDamageEiiP11LevelObject+0x2e>
  3291c6:	46c0      	nop			(mov r8, r8)
  3291c8:	0034aa70 	.word	0x0034aa70
  3291cc:	00000716 	.word	0x00000716
  3291d0:	0000059c 	.word	0x0000059c
  3291d4:	000034a4 	.word	0x000034a4
  3291d8:	00002b3c 	.word	0x00002b3c
  3291dc:	43fa0000 	.word	0x43fa0000
  3291e0:	000179e4 	.word	0x000179e4
