/* _ZN6PlayerD0Ev
 * Player::~Player()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68752
 * Address: 0x00328fd9  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68752
 * Status: analysis listing
 */

00328fd8 <_ZN6PlayerD0Ev>:
  328fd8:	b510      	push	{r4, lr}
  328fda:	1c04      	adds	r4, r0, #0
  328fdc:	f7ff ff4a 	bl	328e74 <_ZN6PlayerD1Ev>
  328fe0:	1c20      	adds	r0, r4, #0
  328fe2:	f758 fa1f 	bl	281424 <_ZdlPv>
  328fe6:	1c20      	adds	r0, r4, #0
  328fe8:	bd10      	pop	{r4, pc}
