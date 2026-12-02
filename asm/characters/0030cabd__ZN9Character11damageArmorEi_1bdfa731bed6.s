/* _ZN9Character11damageArmorEi
 * Character::damageArmor(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51664
 * Address: 0x0030cabd  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51664
 * Status: analysis listing
 */

0030cabc <_ZN9Character11damageArmorEi>:
  30cabc:	4a05      	ldr	r2, [pc, #20]	(30cad4 <_ZN9Character11damageArmorEi+0x18>)
  30cabe:	1c03      	adds	r3, r0, #0
  30cac0:	5880      	ldr	r0, [r0, r2]
  30cac2:	1a41      	subs	r1, r0, r1
  30cac4:	5099      	str	r1, [r3, r2]
  30cac6:	2000      	movs	r0, #0
  30cac8:	2900      	cmp	r1, #0
  30caca:	da02      	bge.n	30cad2 <_ZN9Character11damageArmorEi+0x16>
  30cacc:	4248      	negs	r0, r1
  30cace:	2100      	movs	r1, #0
  30cad0:	5099      	str	r1, [r3, r2]
  30cad2:	4770      	bx	lr
  30cad4:	0000057c 	.word	0x0000057c
