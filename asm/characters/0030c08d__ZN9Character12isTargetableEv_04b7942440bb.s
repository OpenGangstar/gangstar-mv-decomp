/* _ZN9Character12isTargetableEv
 * Character::isTargetable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59207
 * Address: 0x0030c08d  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59207
 * Status: analysis listing
 */

0030c08c <_ZN9Character12isTargetableEv>:
  30c08c:	8880      	ldrh	r0, [r0, #4]
  30c08e:	0740      	lsls	r0, r0, #29
  30c090:	0fc0      	lsrs	r0, r0, #31
  30c092:	4770      	bx	lr
