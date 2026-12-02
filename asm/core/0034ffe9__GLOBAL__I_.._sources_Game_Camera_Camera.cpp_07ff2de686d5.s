/* _GLOBAL__I_.._sources_Game_Camera_Camera.cpp
 * global constructors keyed to .._sources_Game_Camera_Camera.cpp
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14468
 * Address: 0x0034ffe9  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:Camera.cpp
 * Source file candidate: Camera.cpp
 * Section: .text
 * Local source marker: (14454, 'Camera.cpp')
 * Alias local source evidence: [(14454, 'Camera.cpp')]
 * Alias symbol indices: 14468
 * Status: analysis listing
 */

0034ffe8 <_GLOBAL__I_.._sources_Game_Camera_Camera.cpp>:
  34ffe8:	4b04      	ldr	r3, [pc, #16]	(34fffc <_GLOBAL__I_.._sources_Game_Camera_Camera.cpp+0x14>)
  34ffea:	4a05      	ldr	r2, [pc, #20]	(350000 <_GLOBAL__I_.._sources_Game_Camera_Camera.cpp+0x18>)
  34ffec:	447b      	add	r3, pc
  34ffee:	189b      	adds	r3, r3, r2
  34fff0:	22fc      	movs	r2, #252
  34fff2:	0592      	lsls	r2, r2, #22
  34fff4:	601a      	str	r2, [r3, #0]
  34fff6:	605a      	str	r2, [r3, #4]
  34fff8:	609a      	str	r2, [r3, #8]
  34fffa:	4770      	bx	lr
  34fffc:	00323b98 	.word	0x00323b98
  350000:	00434304 	.word	0x00434304
