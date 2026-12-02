/* _ZN3NPC3dieEbb
 * NPC::die(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62090
 * Address: 0x003260a1  Size: 0xfc
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62090
 * Status: analysis listing
 */

003260a0 <_ZN3NPC3dieEbb>:
  3260a0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3260a2:	4657      	mov	r7, sl
  3260a4:	4646      	mov	r6, r8
  3260a6:	b4c0      	push	{r6, r7}
  3260a8:	b08b      	sub	sp, #44
  3260aa:	1c04      	adds	r4, r0, #0
  3260ac:	1c16      	adds	r6, r2, #0
  3260ae:	f7f3 faef 	bl	319690 <_ZN9Character3dieEbb>
  3260b2:	4b37      	ldr	r3, [pc, #220]	(326190 <_ZN3NPC3dieEbb+0xf0>)
  3260b4:	4d37      	ldr	r5, [pc, #220]	(326194 <_ZN3NPC3dieEbb+0xf4>)
  3260b6:	58e3      	ldr	r3, [r4, r3]
  3260b8:	447d      	add	r5, pc
  3260ba:	029a      	lsls	r2, r3, #10
  3260bc:	d40b      	bmi.n	3260d6 <_ZN3NPC3dieEbb+0x36>
  3260be:	1c20      	adds	r0, r4, #0
  3260c0:	f778 fa52 	bl	29e568 <_ZN17GameObjectManager9isCritterEP11LevelObject>
  3260c4:	2800      	cmp	r0, #0
  3260c6:	d013      	beq.n	3260f0 <_ZN3NPC3dieEbb+0x50>
  3260c8:	2e00      	cmp	r6, #0
  3260ca:	d116      	bne.n	3260fa <_ZN3NPC3dieEbb+0x5a>
  3260cc:	b00b      	add	sp, #44
  3260ce:	bc0c      	pop	{r2, r3}
  3260d0:	4690      	mov	r8, r2
  3260d2:	469a      	mov	sl, r3
  3260d4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3260d6:	2100      	movs	r1, #0
  3260d8:	1c20      	adds	r0, r4, #0
  3260da:	f7ff fb7d 	bl	3257d8 <_ZN3NPC10tagForKillEb>
  3260de:	f7e2 fe53 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  3260e2:	f7e0 fdff 	bl	306ce4 <_ZN13ScriptManager12taggedKilledEv>
  3260e6:	1c20      	adds	r0, r4, #0
  3260e8:	f778 fa3e 	bl	29e568 <_ZN17GameObjectManager9isCritterEP11LevelObject>
  3260ec:	2800      	cmp	r0, #0
  3260ee:	d1eb      	bne.n	3260c8 <_ZN3NPC3dieEbb+0x28>
  3260f0:	1c20      	adds	r0, r4, #0
  3260f2:	f7ff fc2f 	bl	325954 <_ZN3NPC11equipWeaponEv>
  3260f6:	2e00      	cmp	r6, #0
  3260f8:	d0e8      	beq.n	3260cc <_ZN3NPC3dieEbb+0x2c>
  3260fa:	f7a7 fe2d 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  3260fe:	1c21      	adds	r1, r4, #0
  326100:	f7a7 fe3c 	bl	2cdd7c <_ZN12StoryManager11isProtectedEP11LevelObject>
  326104:	1e07      	subs	r7, r0, #0
  326106:	d1e1      	bne.n	3260cc <_ZN3NPC3dieEbb+0x2c>
  326108:	26d6      	movs	r6, #214
  32610a:	00f6      	lsls	r6, r6, #3
  32610c:	59a0      	ldr	r0, [r4, r6]
  32610e:	2800      	cmp	r0, #0
  326110:	d01a      	beq.n	326148 <_ZN3NPC3dieEbb+0xa8>
  326112:	8883      	ldrh	r3, [r0, #4]
  326114:	071a      	lsls	r2, r3, #28
  326116:	d517      	bpl.n	326148 <_ZN3NPC3dieEbb+0xa8>
  326118:	f77b fdc2 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  32611c:	ab07      	add	r3, sp, #28
  32611e:	4698      	mov	r8, r3
  326120:	6823      	ldr	r3, [r4, #0]
  326122:	4682      	mov	sl, r0
  326124:	1c21      	adds	r1, r4, #0
  326126:	6ddb      	ldr	r3, [r3, #92]
  326128:	4640      	mov	r0, r8
  32612a:	4798      	blx	r3
  32612c:	4650      	mov	r0, sl
  32612e:	4641      	mov	r1, r8
  326130:	2200      	movs	r2, #0
  326132:	2301      	movs	r3, #1
  326134:	f7fc fd00 	bl	322b38 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib>
  326138:	4b17      	ldr	r3, [pc, #92]	(326198 <_ZN3NPC3dieEbb+0xf8>)
  32613a:	59a1      	ldr	r1, [r4, r6]
  32613c:	58eb      	ldr	r3, [r5, r3]
  32613e:	6818      	ldr	r0, [r3, #0]
  326140:	6803      	ldr	r3, [r0, #0]
  326142:	68db      	ldr	r3, [r3, #12]
  326144:	4798      	blx	r3
  326146:	51a7      	str	r7, [r4, r6]
  326148:	25e0      	movs	r5, #224
  32614a:	00ed      	lsls	r5, r5, #3
  32614c:	5963      	ldr	r3, [r4, r5]
  32614e:	2b00      	cmp	r3, #0
  326150:	ddbc      	ble.n	3260cc <_ZN3NPC3dieEbb+0x2c>
  326152:	1c20      	adds	r0, r4, #0
  326154:	f7e7 fd2e 	bl	30dbb4 <_ZNK9Character14isUnderVehicleEv>
  326158:	2800      	cmp	r0, #0
  32615a:	d10c      	bne.n	326176 <_ZN3NPC3dieEbb+0xd6>
  32615c:	6823      	ldr	r3, [r4, #0]
  32615e:	ae01      	add	r6, sp, #4
  326160:	1c30      	adds	r0, r6, #0
  326162:	1c21      	adds	r1, r4, #0
  326164:	6ddb      	ldr	r3, [r3, #92]
  326166:	4798      	blx	r3
  326168:	5962      	ldr	r2, [r4, r5]
  32616a:	2020      	movs	r0, #32
  32616c:	1c31      	adds	r1, r6, #0
  32616e:	2301      	movs	r3, #1
  326170:	f7fc fce2 	bl	322b38 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib>
  326174:	e7aa      	b.n	3260cc <_ZN3NPC3dieEbb+0x2c>
  326176:	6823      	ldr	r3, [r4, #0]
  326178:	ae04      	add	r6, sp, #16
  32617a:	1c30      	adds	r0, r6, #0
  32617c:	1c21      	adds	r1, r4, #0
  32617e:	6ddb      	ldr	r3, [r3, #92]
  326180:	4798      	blx	r3
  326182:	5962      	ldr	r2, [r4, r5]
  326184:	2021      	movs	r0, #33
  326186:	1c31      	adds	r1, r6, #0
  326188:	2301      	movs	r3, #1
  32618a:	f7fc fcd5 	bl	322b38 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib>
  32618e:	e79d      	b.n	3260cc <_ZN3NPC3dieEbb+0x2c>
  326190:	000006fc 	.word	0x000006fc
  326194:	0034dacc 	.word	0x0034dacc
  326198:	000021ac 	.word	0x000021ac
