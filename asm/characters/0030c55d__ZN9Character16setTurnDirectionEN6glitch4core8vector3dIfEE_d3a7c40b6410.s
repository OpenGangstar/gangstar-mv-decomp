/* _ZN9Character16setTurnDirectionEN6glitch4core8vector3dIfEE
 * Character::setTurnDirection(glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46933
 * Address: 0x0030c55d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46933
 * Status: analysis listing
 */

0030c55c <_ZN9Character16setTurnDirectionEN6glitch4core8vector3dIfEE>:
  30c55c:	680a      	ldr	r2, [r1, #0]
  30c55e:	4b05      	ldr	r3, [pc, #20]	(30c574 <_ZN9Character16setTurnDirectionEN6glitch4core8vector3dIfEE+0x18>)
  30c560:	50c2      	str	r2, [r0, r3]
  30c562:	684a      	ldr	r2, [r1, #4]
  30c564:	23cb      	movs	r3, #203
  30c566:	00db      	lsls	r3, r3, #3
  30c568:	50c2      	str	r2, [r0, r3]
  30c56a:	688a      	ldr	r2, [r1, #8]
  30c56c:	4b02      	ldr	r3, [pc, #8]	(30c578 <_ZN9Character16setTurnDirectionEN6glitch4core8vector3dIfEE+0x1c>)
  30c56e:	50c2      	str	r2, [r0, r3]
  30c570:	4770      	bx	lr
  30c572:	46c0      	nop			(mov r8, r8)
  30c574:	00000654 	.word	0x00000654
  30c578:	0000065c 	.word	0x0000065c
