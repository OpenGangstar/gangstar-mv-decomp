/* _GLOBAL__I_.._sources_Game_Weapon_Explosion.cpp
 * global constructors keyed to .._sources_Game_Weapon_Explosion.cpp
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4239
 * Address: 0x002c35d5  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:Explosion.cpp
 * Source file candidate: Explosion.cpp
 * Section: .text
 * Local source marker: (4235, 'Explosion.cpp')
 * Alias local source evidence: [(4235, 'Explosion.cpp')]
 * Alias symbol indices: 4239
 * Status: analysis listing
 */

002c35d4 <_GLOBAL__I_.._sources_Game_Weapon_Explosion.cpp>:
  2c35d4:	4a0c      	ldr	r2, [pc, #48]	(2c3608 <_GLOBAL__I_.._sources_Game_Weapon_Explosion.cpp+0x34>)
  2c35d6:	4b0d      	ldr	r3, [pc, #52]	(2c360c <_GLOBAL__I_.._sources_Game_Weapon_Explosion.cpp+0x38>)
  2c35d8:	21fc      	movs	r1, #252
  2c35da:	447a      	add	r2, pc
  2c35dc:	18d3      	adds	r3, r2, r3
  2c35de:	0589      	lsls	r1, r1, #22
  2c35e0:	6019      	str	r1, [r3, #0]
  2c35e2:	6059      	str	r1, [r3, #4]
  2c35e4:	6099      	str	r1, [r3, #8]
  2c35e6:	490a      	ldr	r1, [pc, #40]	(2c3610 <_GLOBAL__I_.._sources_Game_Weapon_Explosion.cpp+0x3c>)
  2c35e8:	2009      	movs	r0, #9
  2c35ea:	6118      	str	r0, [r3, #16]
  2c35ec:	1851      	adds	r1, r2, r1
  2c35ee:	60d9      	str	r1, [r3, #12]
  2c35f0:	3124      	adds	r1, #36
  2c35f2:	6159      	str	r1, [r3, #20]
  2c35f4:	2121      	movs	r1, #33
  2c35f6:	6199      	str	r1, [r3, #24]
  2c35f8:	4906      	ldr	r1, [pc, #24]	(2c3614 <_GLOBAL__I_.._sources_Game_Weapon_Explosion.cpp+0x40>)
  2c35fa:	1852      	adds	r2, r2, r1
  2c35fc:	3228      	adds	r2, #40
  2c35fe:	61da      	str	r2, [r3, #28]
  2c3600:	2212      	movs	r2, #18
  2c3602:	621a      	str	r2, [r3, #32]
  2c3604:	4770      	bx	lr
  2c3606:	46c0      	nop			(mov r8, r8)
  2c3608:	003b05aa 	.word	0x003b05aa
  2c360c:	0043169c 	.word	0x0043169c
  2c3610:	fff466b8 	.word	0xfff466b8
  2c3614:	fff46738 	.word	0xfff46738
