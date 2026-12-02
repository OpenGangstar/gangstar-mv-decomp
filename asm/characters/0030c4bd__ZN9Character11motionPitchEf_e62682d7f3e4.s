/* _ZN9Character11motionPitchEf
 * Character::motionPitch(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70546
 * Address: 0x0030c4bd  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70546
 * Status: analysis listing
 */

0030c4bc <_ZN9Character11motionPitchEf>:
  30c4bc:	b510      	push	{r4, lr}
  30c4be:	238f      	movs	r3, #143
  30c4c0:	00db      	lsls	r3, r3, #3
  30c4c2:	50c1      	str	r1, [r0, r3]
  30c4c4:	23ab      	movs	r3, #171
  30c4c6:	00db      	lsls	r3, r3, #3
  30c4c8:	58c0      	ldr	r0, [r0, r3]
  30c4ca:	2800      	cmp	r0, #0
  30c4cc:	d004      	beq.n	30c4d8 <_ZN9Character11motionPitchEf+0x1c>
  30c4ce:	6802      	ldr	r2, [r0, #0]
  30c4d0:	238a      	movs	r3, #138
  30c4d2:	005b      	lsls	r3, r3, #1
  30c4d4:	58d3      	ldr	r3, [r2, r3]
  30c4d6:	4798      	blx	r3
  30c4d8:	bd10      	pop	{r4, pc}
