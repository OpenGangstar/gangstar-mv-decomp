/* _ZNK11LevelObject11GetPositionEv
 * LevelObject::GetPosition() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65963
 * Address: 0x0029fb11  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65963
 * Status: analysis listing
 */

0029fb10 <_ZNK11LevelObject11GetPositionEv>:
  29fb10:	b510      	push	{r4, lr}
  29fb12:	1c04      	adds	r4, r0, #0
  29fb14:	6909      	ldr	r1, [r1, #16]
  29fb16:	f149 fd43 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  29fb1a:	1c20      	adds	r0, r4, #0
  29fb1c:	bd10      	pop	{r4, pc}
