/* _ZN9Character10accelerateEf
 * Character::accelerate(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70281
 * Address: 0x0030f9e9  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70281
 * Status: analysis listing
 */

0030f9e8 <_ZN9Character10accelerateEf>:
  30f9e8:	b510      	push	{r4, lr}
  30f9ea:	238d      	movs	r3, #141
  30f9ec:	00db      	lsls	r3, r3, #3
  30f9ee:	50c1      	str	r1, [r0, r3]
  30f9f0:	23ab      	movs	r3, #171
  30f9f2:	00db      	lsls	r3, r3, #3
  30f9f4:	58c0      	ldr	r0, [r0, r3]
  30f9f6:	2800      	cmp	r0, #0
  30f9f8:	d001      	beq.n	30f9fe <_ZN9Character10accelerateEf+0x16>
  30f9fa:	f036 f9e1 	bl	345dc0 <_ZN7Vehicle10accelerateEf>
  30f9fe:	bd10      	pop	{r4, pc}
