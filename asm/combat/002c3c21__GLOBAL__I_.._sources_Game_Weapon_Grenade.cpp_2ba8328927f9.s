/* _GLOBAL__I_.._sources_Game_Weapon_Grenade.cpp
 * global constructors keyed to .._sources_Game_Weapon_Grenade.cpp
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4266
 * Address: 0x002c3c21  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:Grenade.cpp
 * Source file candidate: Grenade.cpp
 * Section: .text
 * Local source marker: (4261, 'Grenade.cpp')
 * Alias local source evidence: [(4261, 'Grenade.cpp')]
 * Alias symbol indices: 4266
 * Status: analysis listing
 */

002c3c20 <_GLOBAL__I_.._sources_Game_Weapon_Grenade.cpp>:
  2c3c20:	4b04      	ldr	r3, [pc, #16]	(2c3c34 <_GLOBAL__I_.._sources_Game_Weapon_Grenade.cpp+0x14>)
  2c3c22:	4a05      	ldr	r2, [pc, #20]	(2c3c38 <_GLOBAL__I_.._sources_Game_Weapon_Grenade.cpp+0x18>)
  2c3c24:	447b      	add	r3, pc
  2c3c26:	189b      	adds	r3, r3, r2
  2c3c28:	22fc      	movs	r2, #252
  2c3c2a:	0592      	lsls	r2, r2, #22
  2c3c2c:	601a      	str	r2, [r3, #0]
  2c3c2e:	605a      	str	r2, [r3, #4]
  2c3c30:	609a      	str	r2, [r3, #8]
  2c3c32:	4770      	bx	lr
  2c3c34:	003aff60 	.word	0x003aff60
  2c3c38:	004316e4 	.word	0x004316e4
