/* _ZN11CWalkingHud12notNearCoverEv
 * CWalkingHud::notNearCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52323
 * Address: 0x002b7e35  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: CWalkingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52323
 * Status: analysis listing
 */

002b7e34 <_ZN11CWalkingHud12notNearCoverEv>:
  2b7e34:	b510      	push	{r4, lr}
  2b7e36:	6903      	ldr	r3, [r0, #16]
  2b7e38:	1c04      	adds	r4, r0, #0
  2b7e3a:	6ed8      	ldr	r0, [r3, #108]
  2b7e3c:	6803      	ldr	r3, [r0, #0]
  2b7e3e:	68db      	ldr	r3, [r3, #12]
  2b7e40:	4798      	blx	r3
  2b7e42:	68a2      	ldr	r2, [r4, #8]
  2b7e44:	4b01      	ldr	r3, [pc, #4]	(2b7e4c <_ZN11CWalkingHud12notNearCoverEv+0x18>)
  2b7e46:	4013      	ands	r3, r2
  2b7e48:	60a3      	str	r3, [r4, #8]
  2b7e4a:	bd10      	pop	{r4, pc}
  2b7e4c:	fffffdff 	.word	0xfffffdff
