/* _ZNK9Character14getCoverFacingEv
 * Character::getCoverFacing() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46904
 * Address: 0x0030c511  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46904
 * Status: analysis listing
 */

0030c510 <_ZNK9Character14getCoverFacingEv>:
  30c510:	2300      	movs	r3, #0
  30c512:	6003      	str	r3, [r0, #0]
  30c514:	6043      	str	r3, [r0, #4]
  30c516:	6083      	str	r3, [r0, #8]
  30c518:	23fd      	movs	r3, #253
  30c51a:	009b      	lsls	r3, r3, #2
  30c51c:	58cb      	ldr	r3, [r1, r3]
  30c51e:	2280      	movs	r2, #128
  30c520:	0612      	lsls	r2, r2, #24
  30c522:	189b      	adds	r3, r3, r2
  30c524:	6003      	str	r3, [r0, #0]
  30c526:	23fe      	movs	r3, #254
  30c528:	009b      	lsls	r3, r3, #2
  30c52a:	58cb      	ldr	r3, [r1, r3]
  30c52c:	189b      	adds	r3, r3, r2
  30c52e:	6043      	str	r3, [r0, #4]
  30c530:	23ff      	movs	r3, #255
  30c532:	009b      	lsls	r3, r3, #2
  30c534:	58cb      	ldr	r3, [r1, r3]
  30c536:	6083      	str	r3, [r0, #8]
  30c538:	4770      	bx	lr
