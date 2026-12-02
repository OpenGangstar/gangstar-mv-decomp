/* _ZN9Character4fallEv
 * Character::fall()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65534
 * Address: 0x0030c60d  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65534
 * Status: analysis listing
 */

0030c60c <_ZN9Character4fallEv>:
  30c60c:	b510      	push	{r4, lr}
  30c60e:	b084      	sub	sp, #16
  30c610:	2106      	movs	r1, #6
  30c612:	6802      	ldr	r2, [r0, #0]
  30c614:	9100      	str	r1, [sp, #0]
  30c616:	217d      	movs	r1, #125
  30c618:	9101      	str	r1, [sp, #4]
  30c61a:	23c4      	movs	r3, #196
  30c61c:	2100      	movs	r1, #0
  30c61e:	9102      	str	r1, [sp, #8]
  30c620:	005b      	lsls	r3, r3, #1
  30c622:	58d4      	ldr	r4, [r2, r3]
  30c624:	22fe      	movs	r2, #254
  30c626:	214d      	movs	r1, #77
  30c628:	0592      	lsls	r2, r2, #22
  30c62a:	2300      	movs	r3, #0
  30c62c:	47a0      	blx	r4
  30c62e:	b004      	add	sp, #16
  30c630:	bd10      	pop	{r4, pc}
