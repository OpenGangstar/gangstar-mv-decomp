/* _ZNK9Character16isThrowingDriverEv
 * Character::isThrowingDriver() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56012
 * Address: 0x0030d981  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56012
 * Status: analysis listing
 */

0030d980 <_ZNK9Character16isThrowingDriverEv>:
  30d980:	b510      	push	{r4, lr}
  30d982:	1c04      	adds	r4, r0, #0
  30d984:	342c      	adds	r4, #44
  30d986:	1c20      	adds	r0, r4, #0
  30d988:	21a0      	movs	r1, #160
  30d98a:	f027 fe45 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  30d98e:	1c03      	adds	r3, r0, #0
  30d990:	2001      	movs	r0, #1
  30d992:	2b00      	cmp	r3, #0
  30d994:	d103      	bne.n	30d99e <_ZNK9Character16isThrowingDriverEv+0x1e>
  30d996:	1c20      	adds	r0, r4, #0
  30d998:	21a1      	movs	r1, #161
  30d99a:	f027 fe3d 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  30d99e:	bd10      	pop	{r4, pc}
