/* _GLOBAL__I_.._sources_Game_HUD_Elements_MiniMap.cpp
 * global constructors keyed to .._sources_Game_HUD_Elements_MiniMap.cpp
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3496
 * Address: 0x002bb9bd  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:MiniMap.cpp
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Local source marker: (3493, 'MiniMap.cpp')
 * Alias local source evidence: [(3493, 'MiniMap.cpp')]
 * Alias symbol indices: 3496
 * Status: analysis listing
 */

002bb9bc <_GLOBAL__I_.._sources_Game_HUD_Elements_MiniMap.cpp>:
  2bb9bc:	4b04      	ldr	r3, [pc, #16]	(2bb9d0 <_GLOBAL__I_.._sources_Game_HUD_Elements_MiniMap.cpp+0x14>)
  2bb9be:	4a05      	ldr	r2, [pc, #20]	(2bb9d4 <_GLOBAL__I_.._sources_Game_HUD_Elements_MiniMap.cpp+0x18>)
  2bb9c0:	447b      	add	r3, pc
  2bb9c2:	189b      	adds	r3, r3, r2
  2bb9c4:	22fc      	movs	r2, #252
  2bb9c6:	0592      	lsls	r2, r2, #22
  2bb9c8:	601a      	str	r2, [r3, #0]
  2bb9ca:	605a      	str	r2, [r3, #4]
  2bb9cc:	609a      	str	r2, [r3, #8]
  2bb9ce:	4770      	bx	lr
  2bb9d0:	003b81c4 	.word	0x003b81c4
  2bb9d4:	0043152c 	.word	0x0043152c
