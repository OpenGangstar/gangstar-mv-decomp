/* _GLOBAL__I_.._sources_Game_Weapon_Rocket.cpp
 * global constructors keyed to .._sources_Game_Weapon_Rocket.cpp
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4328
 * Address: 0x002c4e59  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:Rocket.cpp
 * Source file candidate: Rocket.cpp
 * Section: .text
 * Local source marker: (4323, 'Rocket.cpp')
 * Alias local source evidence: [(4323, 'Rocket.cpp')]
 * Alias symbol indices: 4328
 * Status: analysis listing
 */

002c4e58 <_GLOBAL__I_.._sources_Game_Weapon_Rocket.cpp>:
  2c4e58:	4b04      	ldr	r3, [pc, #16]	(2c4e6c <_GLOBAL__I_.._sources_Game_Weapon_Rocket.cpp+0x14>)
  2c4e5a:	4a05      	ldr	r2, [pc, #20]	(2c4e70 <_GLOBAL__I_.._sources_Game_Weapon_Rocket.cpp+0x18>)
  2c4e5c:	447b      	add	r3, pc
  2c4e5e:	189b      	adds	r3, r3, r2
  2c4e60:	22fc      	movs	r2, #252
  2c4e62:	0592      	lsls	r2, r2, #22
  2c4e64:	601a      	str	r2, [r3, #0]
  2c4e66:	605a      	str	r2, [r3, #4]
  2c4e68:	609a      	str	r2, [r3, #8]
  2c4e6a:	4770      	bx	lr
  2c4e6c:	003aed28 	.word	0x003aed28
  2c4e70:	004316fc 	.word	0x004316fc
