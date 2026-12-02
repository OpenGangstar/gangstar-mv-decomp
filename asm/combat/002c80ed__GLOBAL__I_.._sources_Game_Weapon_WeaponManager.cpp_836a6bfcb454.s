/* _GLOBAL__I_.._sources_Game_Weapon_WeaponManager.cpp
 * global constructors keyed to .._sources_Game_Weapon_WeaponManager.cpp
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4502
 * Address: 0x002c80ed  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:WeaponManager.cpp
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: (4451, 'WeaponManager.cpp')
 * Alias local source evidence: [(4451, 'WeaponManager.cpp')]
 * Alias symbol indices: 4502
 * Status: analysis listing
 */

002c80ec <_GLOBAL__I_.._sources_Game_Weapon_WeaponManager.cpp>:
  2c80ec:	b510      	push	{r4, lr}
  2c80ee:	4c10      	ldr	r4, [pc, #64]	(2c8130 <_GLOBAL__I_.._sources_Game_Weapon_WeaponManager.cpp+0x44>)
  2c80f0:	4b10      	ldr	r3, [pc, #64]	(2c8134 <_GLOBAL__I_.._sources_Game_Weapon_WeaponManager.cpp+0x48>)
  2c80f2:	22fc      	movs	r2, #252
  2c80f4:	447c      	add	r4, pc
  2c80f6:	18e3      	adds	r3, r4, r3
  2c80f8:	0592      	lsls	r2, r2, #22
  2c80fa:	60da      	str	r2, [r3, #12]
  2c80fc:	611a      	str	r2, [r3, #16]
  2c80fe:	615a      	str	r2, [r3, #20]
  2c8100:	4a0d      	ldr	r2, [pc, #52]	(2c8138 <_GLOBAL__I_.._sources_Game_Weapon_WeaponManager.cpp+0x4c>)
  2c8102:	18a2      	adds	r2, r4, r2
  2c8104:	1c11      	adds	r1, r2, #0
  2c8106:	3264      	adds	r2, #100
  2c8108:	621a      	str	r2, [r3, #32]
  2c810a:	2221      	movs	r2, #33
  2c810c:	625a      	str	r2, [r3, #36]
  2c810e:	4a0b      	ldr	r2, [pc, #44]	(2c813c <_GLOBAL__I_.._sources_Game_Weapon_WeaponManager.cpp+0x50>)
  2c8110:	3140      	adds	r1, #64
  2c8112:	6199      	str	r1, [r3, #24]
  2c8114:	18a2      	adds	r2, r4, r2
  2c8116:	3268      	adds	r2, #104
  2c8118:	2109      	movs	r1, #9
  2c811a:	629a      	str	r2, [r3, #40]
  2c811c:	2212      	movs	r2, #18
  2c811e:	61d9      	str	r1, [r3, #28]
  2c8120:	62da      	str	r2, [r3, #44]
  2c8122:	f7ff ffbb 	bl	2c809c <_ZN13WeaponManager5setupEv>
  2c8126:	4b06      	ldr	r3, [pc, #24]	(2c8140 <_GLOBAL__I_.._sources_Game_Weapon_WeaponManager.cpp+0x54>)
  2c8128:	58e3      	ldr	r3, [r4, r3]
  2c812a:	6018      	str	r0, [r3, #0]
  2c812c:	bd10      	pop	{r4, pc}
  2c812e:	46c0      	nop			(mov r8, r8)
  2c8130:	003aba90 	.word	0x003aba90
  2c8134:	00431730 	.word	0x00431730
  2c8138:	fff46aac 	.word	0xfff46aac
  2c813c:	fff46b2c 	.word	0xfff46b2c
  2c8140:	00001224 	.word	0x00001224
