/* _ZN9Character18removeSubAnimationEi
 * Character::removeSubAnimation(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69668
 * Address: 0x0030c919  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69668
 * Status: analysis listing
 */

0030c918 <_ZN9Character18removeSubAnimationEi>:
  30c918:	b530      	push	{r4, r5, lr}
  30c91a:	b085      	sub	sp, #20
  30c91c:	6804      	ldr	r4, [r0, #0]
  30c91e:	2506      	movs	r5, #6
  30c920:	9101      	str	r1, [sp, #4]
  30c922:	22c2      	movs	r2, #194
  30c924:	2100      	movs	r1, #0
  30c926:	9500      	str	r5, [sp, #0]
  30c928:	9102      	str	r1, [sp, #8]
  30c92a:	0052      	lsls	r2, r2, #1
  30c92c:	2302      	movs	r3, #2
  30c92e:	58a4      	ldr	r4, [r4, r2]
  30c930:	425b      	negs	r3, r3
  30c932:	22fe      	movs	r2, #254
  30c934:	1c19      	adds	r1, r3, #0
  30c936:	0592      	lsls	r2, r2, #22
  30c938:	2300      	movs	r3, #0
  30c93a:	47a0      	blx	r4
  30c93c:	b005      	add	sp, #20
  30c93e:	bd30      	pop	{r4, r5, pc}
