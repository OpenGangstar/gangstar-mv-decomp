/* _ZN9Character4landEv
 * Character::land()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48898
 * Address: 0x0030c635  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48898
 * Status: analysis listing
 */

0030c634 <_ZN9Character4landEv>:
  30c634:	b510      	push	{r4, lr}
  30c636:	b084      	sub	sp, #16
  30c638:	2106      	movs	r1, #6
  30c63a:	6802      	ldr	r2, [r0, #0]
  30c63c:	9100      	str	r1, [sp, #0]
  30c63e:	217d      	movs	r1, #125
  30c640:	9101      	str	r1, [sp, #4]
  30c642:	23c4      	movs	r3, #196
  30c644:	2100      	movs	r1, #0
  30c646:	9102      	str	r1, [sp, #8]
  30c648:	005b      	lsls	r3, r3, #1
  30c64a:	58d4      	ldr	r4, [r2, r3]
  30c64c:	22fe      	movs	r2, #254
  30c64e:	215e      	movs	r1, #94
  30c650:	0592      	lsls	r2, r2, #22
  30c652:	2300      	movs	r3, #0
  30c654:	47a0      	blx	r4
  30c656:	b004      	add	sp, #16
  30c658:	bd10      	pop	{r4, pc}
