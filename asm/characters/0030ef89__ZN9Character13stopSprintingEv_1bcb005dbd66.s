/* _ZN9Character13stopSprintingEv
 * Character::stopSprinting()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48011
 * Address: 0x0030ef89  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48011
 * Status: analysis listing
 */

0030ef88 <_ZN9Character13stopSprintingEv>:
  30ef88:	b510      	push	{r4, lr}
  30ef8a:	2100      	movs	r1, #0
  30ef8c:	2200      	movs	r2, #0
  30ef8e:	f7ff ff6f 	bl	30ee70 <_ZN9Character16setMoveAnimationEfb>
  30ef92:	bd10      	pop	{r4, pc}
