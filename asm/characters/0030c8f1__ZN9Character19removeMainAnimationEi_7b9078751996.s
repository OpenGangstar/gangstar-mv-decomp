/* _ZN9Character19removeMainAnimationEi
 * Character::removeMainAnimation(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49552
 * Address: 0x0030c8f1  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49552
 * Status: analysis listing
 */

0030c8f0 <_ZN9Character19removeMainAnimationEi>:
  30c8f0:	b530      	push	{r4, r5, lr}
  30c8f2:	b085      	sub	sp, #20
  30c8f4:	6804      	ldr	r4, [r0, #0]
  30c8f6:	2506      	movs	r5, #6
  30c8f8:	9101      	str	r1, [sp, #4]
  30c8fa:	22c2      	movs	r2, #194
  30c8fc:	2100      	movs	r1, #0
  30c8fe:	9500      	str	r5, [sp, #0]
  30c900:	9102      	str	r1, [sp, #8]
  30c902:	0052      	lsls	r2, r2, #1
  30c904:	2301      	movs	r3, #1
  30c906:	58a4      	ldr	r4, [r4, r2]
  30c908:	425b      	negs	r3, r3
  30c90a:	22fe      	movs	r2, #254
  30c90c:	1c19      	adds	r1, r3, #0
  30c90e:	0592      	lsls	r2, r2, #22
  30c910:	2300      	movs	r3, #0
  30c912:	47a0      	blx	r4
  30c914:	b005      	add	sp, #20
  30c916:	bd30      	pop	{r4, r5, pc}
