/* _ZNK9Character6isDownEv
 * Character::isDown() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61034
 * Address: 0x0030d95d  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61034
 * Status: analysis listing
 */

0030d95c <_ZNK9Character6isDownEv>:
  30d95c:	b510      	push	{r4, lr}
  30d95e:	1c04      	adds	r4, r0, #0
  30d960:	342c      	adds	r4, #44
  30d962:	2101      	movs	r1, #1
  30d964:	1c20      	adds	r0, r4, #0
  30d966:	4249      	negs	r1, r1
  30d968:	f027 fe56 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  30d96c:	1c03      	adds	r3, r0, #0
  30d96e:	2001      	movs	r0, #1
  30d970:	2b00      	cmp	r3, #0
  30d972:	d103      	bne.n	30d97c <_ZNK9Character6isDownEv+0x20>
  30d974:	1c20      	adds	r0, r4, #0
  30d976:	2149      	movs	r1, #73
  30d978:	f027 fe4e 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  30d97c:	bd10      	pop	{r4, pc}
