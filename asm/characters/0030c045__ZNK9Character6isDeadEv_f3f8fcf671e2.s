/* _ZNK9Character6isDeadEv
 * Character::isDead() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57515
 * Address: 0x0030c045  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57515
 * Status: analysis listing
 */

0030c044 <_ZNK9Character6isDeadEv>:
  30c044:	4b03      	ldr	r3, [pc, #12]	(30c054 <_ZNK9Character6isDeadEv+0x10>)
  30c046:	58c3      	ldr	r3, [r0, r3]
  30c048:	2001      	movs	r0, #1
  30c04a:	045a      	lsls	r2, r3, #17
  30c04c:	d401      	bmi.n	30c052 <_ZNK9Character6isDeadEv+0xe>
  30c04e:	0498      	lsls	r0, r3, #18
  30c050:	0fc0      	lsrs	r0, r0, #31
  30c052:	4770      	bx	lr
  30c054:	00000584 	.word	0x00000584
