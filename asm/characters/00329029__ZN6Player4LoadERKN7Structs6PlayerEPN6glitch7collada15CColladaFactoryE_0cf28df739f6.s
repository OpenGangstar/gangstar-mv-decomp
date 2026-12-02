/* _ZN6Player4LoadERKN7Structs6PlayerEPN6glitch7collada15CColladaFactoryE
 * Player::Load(Structs::Player const&, glitch::collada::CColladaFactory*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66449
 * Address: 0x00329029  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66449
 * Status: analysis listing
 */

00329028 <_ZN6Player4LoadERKN7Structs6PlayerEPN6glitch7collada15CColladaFactoryE>:
  329028:	b5f0      	push	{r4, r5, r6, r7, lr}
  32902a:	4647      	mov	r7, r8
  32902c:	b480      	push	{r7}
  32902e:	6cca      	ldr	r2, [r1, #76]
  329030:	239e      	movs	r3, #158
  329032:	00db      	lsls	r3, r3, #3
  329034:	50c2      	str	r2, [r0, r3]
  329036:	6e4a      	ldr	r2, [r1, #100]
  329038:	4b28      	ldr	r3, [pc, #160]	(3290dc <_ZN6Player4LoadERKN7Structs6PlayerEPN6glitch7collada15CColladaFactoryE+0xb4>)
  32903a:	1c04      	adds	r4, r0, #0
  32903c:	1c0d      	adds	r5, r1, #0
  32903e:	50c2      	str	r2, [r0, r3]
  329040:	1d03      	adds	r3, r0, #4
  329042:	1c18      	adds	r0, r3, #0
  329044:	2200      	movs	r2, #0
  329046:	4698      	mov	r8, r3
  329048:	f7e9 f974 	bl	312334 <_ZN9Character4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  32904c:	6dea      	ldr	r2, [r5, #92]
  32904e:	238d      	movs	r3, #141
  329050:	00db      	lsls	r3, r3, #3
  329052:	50e2      	str	r2, [r4, r3]
  329054:	6c6b      	ldr	r3, [r5, #68]
  329056:	27b9      	movs	r7, #185
  329058:	00bf      	lsls	r7, r7, #2
  32905a:	51e3      	str	r3, [r4, r7]
  32905c:	f776 f8f6 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  329060:	59e1      	ldr	r1, [r4, r7]
  329062:	f006 febf 	bl	32fde4 <_ZNK16AnimationManager15getAnimationSetEi>
  329066:	1c01      	adds	r1, r0, #0
  329068:	1c20      	adds	r0, r4, #0
  32906a:	3030      	adds	r0, #48
  32906c:	f7fc f906 	bl	32527c <_ZN4Data12AnimationSetaSERKS0_>
  329070:	6eaa      	ldr	r2, [r5, #104]
  329072:	4b1b      	ldr	r3, [pc, #108]	(3290e0 <_ZN6Player4LoadERKN7Structs6PlayerEPN6glitch7collada15CColladaFactoryE+0xb8>)
  329074:	2100      	movs	r1, #0
  329076:	1c20      	adds	r0, r4, #0
  329078:	50e2      	str	r2, [r4, r3]
  32907a:	6e2a      	ldr	r2, [r5, #96]
  32907c:	23da      	movs	r3, #218
  32907e:	00db      	lsls	r3, r3, #3
  329080:	50e2      	str	r2, [r4, r3]
  329082:	2200      	movs	r2, #0
  329084:	f7ff fc9c 	bl	3289c0 <_ZN6Player13switchContextENS_8eContextEb>
  329088:	f776 f8e0 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  32908c:	6823      	ldr	r3, [r4, #0]
  32908e:	1c07      	adds	r7, r0, #0
  329090:	1c20      	adds	r0, r4, #0
  329092:	6c9b      	ldr	r3, [r3, #72]
  329094:	4798      	blx	r3
  329096:	4641      	mov	r1, r8
  329098:	1c02      	adds	r2, r0, #0
  32909a:	1c38      	adds	r0, r7, #0
  32909c:	f006 ff1e 	bl	32fedc <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon>
  3290a0:	6eea      	ldr	r2, [r5, #108]
  3290a2:	4b10      	ldr	r3, [pc, #64]	(3290e4 <_ZN6Player4LoadERKN7Structs6PlayerEPN6glitch7collada15CColladaFactoryE+0xbc>)
  3290a4:	4640      	mov	r0, r8
  3290a6:	4e10      	ldr	r6, [pc, #64]	(3290e8 <_ZN6Player4LoadERKN7Structs6PlayerEPN6glitch7collada15CColladaFactoryE+0xc0>)
  3290a8:	50e2      	str	r2, [r4, r3]
  3290aa:	6862      	ldr	r2, [r4, #4]
  3290ac:	23b0      	movs	r3, #176
  3290ae:	447e      	add	r6, pc
  3290b0:	58d3      	ldr	r3, [r2, r3]
  3290b2:	4798      	blx	r3
  3290b4:	6daa      	ldr	r2, [r5, #88]
  3290b6:	23b8      	movs	r3, #184
  3290b8:	00db      	lsls	r3, r3, #3
  3290ba:	50e2      	str	r2, [r4, r3]
  3290bc:	4b0b      	ldr	r3, [pc, #44]	(3290ec <_ZN6Player4LoadERKN7Structs6PlayerEPN6glitch7collada15CColladaFactoryE+0xc4>)
  3290be:	6822      	ldr	r2, [r4, #0]
  3290c0:	1c20      	adds	r0, r4, #0
  3290c2:	58f3      	ldr	r3, [r6, r3]
  3290c4:	681d      	ldr	r5, [r3, #0]
  3290c6:	2390      	movs	r3, #144
  3290c8:	58d3      	ldr	r3, [r2, r3]
  3290ca:	4798      	blx	r3
  3290cc:	2201      	movs	r2, #1
  3290ce:	1c01      	adds	r1, r0, #0
  3290d0:	1c28      	adds	r0, r5, #0
  3290d2:	f79e fc17 	bl	2c7904 <_ZN13WeaponManager13unlimitedAmmoER11WeaponInfosb>
  3290d6:	bc04      	pop	{r2}
  3290d8:	4690      	mov	r8, r2
  3290da:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3290dc:	0000058c 	.word	0x0000058c
  3290e0:	000006cc 	.word	0x000006cc
  3290e4:	000005dc 	.word	0x000005dc
  3290e8:	0034aad6 	.word	0x0034aad6
  3290ec:	00001224 	.word	0x00001224
