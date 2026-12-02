/* _ZN9Character15clearFollowPathEv
 * Character::clearFollowPath()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71807
 * Address: 0x0030c1c5  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71807
 * Status: analysis listing
 */

0030c1c4 <_ZN9Character15clearFollowPathEv>:
  30c1c4:	b510      	push	{r4, lr}
  30c1c6:	2100      	movs	r1, #0
  30c1c8:	2200      	movs	r2, #0
  30c1ca:	2300      	movs	r3, #0
  30c1cc:	f7ff ffe8 	bl	30c1a0 <_ZN9Character13setFollowPathEPK4Pathbi>
  30c1d0:	bd10      	pop	{r4, pc}
