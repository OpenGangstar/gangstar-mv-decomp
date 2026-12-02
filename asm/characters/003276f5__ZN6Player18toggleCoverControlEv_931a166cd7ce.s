/* _ZN6Player18toggleCoverControlEv
 * Player::toggleCoverControl()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72379
 * Address: 0x003276f5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72379
 * Status: analysis listing
 */

003276f4 <_ZN6Player18toggleCoverControlEv>:
  3276f4:	23f3      	movs	r3, #243
  3276f6:	00db      	lsls	r3, r3, #3
  3276f8:	58c2      	ldr	r2, [r0, r3]
  3276fa:	2a01      	cmp	r2, #1
  3276fc:	d002      	beq.n	327704 <_ZN6Player18toggleCoverControlEv+0x10>
  3276fe:	2201      	movs	r2, #1
  327700:	50c2      	str	r2, [r0, r3]
  327702:	4770      	bx	lr
  327704:	2200      	movs	r2, #0
  327706:	50c2      	str	r2, [r0, r3]
  327708:	e7fb      	b.n	327702 <_ZN6Player18toggleCoverControlEv+0xe>
