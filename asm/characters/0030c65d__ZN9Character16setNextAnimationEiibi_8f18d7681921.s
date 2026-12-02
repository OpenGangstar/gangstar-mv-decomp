/* _ZN9Character16setNextAnimationEiibi
 * Character::setNextAnimation(int, int, bool, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72439
 * Address: 0x0030c65d  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72439
 * Status: analysis listing
 */

0030c65c <_ZN9Character16setNextAnimationEiibi>:
  30c65c:	4b03      	ldr	r3, [pc, #12]	(30c66c <_ZN9Character16setNextAnimationEiibi+0x10>)
  30c65e:	58c3      	ldr	r3, [r0, r3]
  30c660:	051a      	lsls	r2, r3, #20
  30c662:	d402      	bmi.n	30c66a <_ZN9Character16setNextAnimationEiibi+0xe>
  30c664:	23dc      	movs	r3, #220
  30c666:	00db      	lsls	r3, r3, #3
  30c668:	50c1      	str	r1, [r0, r3]
  30c66a:	4770      	bx	lr
  30c66c:	00000584 	.word	0x00000584
