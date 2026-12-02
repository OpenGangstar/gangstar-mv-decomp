/* _ZNK9Character18getGuardZoneCenterEv
 * Character::getGuardZoneCenter() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60879
 * Address: 0x0030daad  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60879
 * Status: analysis listing
 */

0030daac <_ZNK9Character18getGuardZoneCenterEv>:
  30daac:	b510      	push	{r4, lr}
  30daae:	23bc      	movs	r3, #188
  30dab0:	00db      	lsls	r3, r3, #3
  30dab2:	58cb      	ldr	r3, [r1, r3]
  30dab4:	1c04      	adds	r4, r0, #0
  30dab6:	2b00      	cmp	r3, #0
  30dab8:	d004      	beq.n	30dac4 <_ZNK9Character18getGuardZoneCenterEv+0x18>
  30daba:	680b      	ldr	r3, [r1, #0]
  30dabc:	6ddb      	ldr	r3, [r3, #92]
  30dabe:	4798      	blx	r3
  30dac0:	1c20      	adds	r0, r4, #0
  30dac2:	bd10      	pop	{r4, pc}
  30dac4:	23be      	movs	r3, #190
  30dac6:	00db      	lsls	r3, r3, #3
  30dac8:	18c9      	adds	r1, r1, r3
  30daca:	f022 f825 	bl	32fb18 <_ZNK14Transformation11GetPositionEv>
  30dace:	e7f7      	b.n	30dac0 <_ZNK9Character18getGuardZoneCenterEv+0x14>
