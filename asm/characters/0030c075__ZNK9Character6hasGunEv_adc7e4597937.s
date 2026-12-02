/* _ZNK9Character6hasGunEv
 * Character::hasGun() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61985
 * Address: 0x0030c075  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61985
 * Status: analysis listing
 */

0030c074 <_ZNK9Character6hasGunEv>:
  30c074:	4a04      	ldr	r2, [pc, #16]	(30c088 <_ZNK9Character6hasGunEv+0x14>)
  30c076:	2301      	movs	r3, #1
  30c078:	5882      	ldr	r2, [r0, r2]
  30c07a:	2a02      	cmp	r2, #2
  30c07c:	dc00      	bgt.n	30c080 <_ZNK9Character6hasGunEv+0xc>
  30c07e:	2300      	movs	r3, #0
  30c080:	061b      	lsls	r3, r3, #24
  30c082:	0e18      	lsrs	r0, r3, #24
  30c084:	4770      	bx	lr
  30c086:	46c0      	nop			(mov r8, r8)
  30c088:	000006b4 	.word	0x000006b4
