/* _ZN9Character15setCameraOffsetERKN6glitch4core8vector3dIfEE
 * Character::setCameraOffset(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65769
 * Address: 0x0030bfb1  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65769
 * Status: analysis listing
 */

0030bfb0 <_ZN9Character15setCameraOffsetERKN6glitch4core8vector3dIfEE>:
  30bfb0:	680a      	ldr	r2, [r1, #0]
  30bfb2:	23a1      	movs	r3, #161
  30bfb4:	00db      	lsls	r3, r3, #3
  30bfb6:	50c2      	str	r2, [r0, r3]
  30bfb8:	684a      	ldr	r2, [r1, #4]
  30bfba:	4b03      	ldr	r3, [pc, #12]	(30bfc8 <_ZN9Character15setCameraOffsetERKN6glitch4core8vector3dIfEE+0x18>)
  30bfbc:	50c2      	str	r2, [r0, r3]
  30bfbe:	688a      	ldr	r2, [r1, #8]
  30bfc0:	23a2      	movs	r3, #162
  30bfc2:	00db      	lsls	r3, r3, #3
  30bfc4:	50c2      	str	r2, [r0, r3]
  30bfc6:	4770      	bx	lr
  30bfc8:	0000050c 	.word	0x0000050c
