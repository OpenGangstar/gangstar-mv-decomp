/* _ZN15TouchScreenBase5getIDEl
 * TouchScreenBase::getID(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66652
 * Address: 0x00367849  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66652
 * Status: analysis listing
 */

00367848 <_ZN15TouchScreenBase5getIDEl>:
  367848:	b530      	push	{r4, r5, lr}
  36784a:	1c02      	adds	r2, r0, #0
  36784c:	2501      	movs	r5, #1
  36784e:	1c03      	adds	r3, r0, #0
  367850:	3234      	adds	r2, #52
  367852:	2000      	movs	r0, #0
  367854:	426d      	negs	r5, r5
  367856:	e003      	b.n	367860 <_ZN15TouchScreenBase5getIDEl+0x18>
  367858:	3001      	adds	r0, #1
  36785a:	3238      	adds	r2, #56
  36785c:	2808      	cmp	r0, #8
  36785e:	d00c      	beq.n	36787a <_ZN15TouchScreenBase5getIDEl+0x32>
  367860:	6854      	ldr	r4, [r2, #4]
  367862:	428c      	cmp	r4, r1
  367864:	d00f      	beq.n	367886 <_ZN15TouchScreenBase5getIDEl+0x3e>
  367866:	7814      	ldrb	r4, [r2, #0]
  367868:	2c00      	cmp	r4, #0
  36786a:	d1f5      	bne.n	367858 <_ZN15TouchScreenBase5getIDEl+0x10>
  36786c:	1c6c      	adds	r4, r5, #1
  36786e:	d1f3      	bne.n	367858 <_ZN15TouchScreenBase5getIDEl+0x10>
  367870:	1c05      	adds	r5, r0, #0
  367872:	3001      	adds	r0, #1
  367874:	3238      	adds	r2, #56
  367876:	2808      	cmp	r0, #8
  367878:	d1f2      	bne.n	367860 <_ZN15TouchScreenBase5getIDEl+0x18>
  36787a:	1c6a      	adds	r2, r5, #1
  36787c:	00d0      	lsls	r0, r2, #3
  36787e:	1a82      	subs	r2, r0, r2
  367880:	00d2      	lsls	r2, r2, #3
  367882:	50d1      	str	r1, [r2, r3]
  367884:	1c28      	adds	r0, r5, #0
  367886:	bd30      	pop	{r4, r5, pc}
