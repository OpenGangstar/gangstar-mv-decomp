/* _ZN4Item11SetPositionERKN6glitch4core8vector3dIfEE
 * Item::SetPosition(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57585
 * Address: 0x003227e1  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57585
 * Status: analysis listing
 */

003227e0 <_ZN4Item11SetPositionERKN6glitch4core8vector3dIfEE>:
  3227e0:	b570      	push	{r4, r5, r6, lr}
  3227e2:	1c05      	adds	r5, r0, #0
  3227e4:	1c0c      	adds	r4, r1, #0
  3227e6:	f77c ffef 	bl	29f7c8 <_ZN11LevelObject11SetPositionERKN6glitch4core8vector3dIfEE>
  3227ea:	1c28      	adds	r0, r5, #0
  3227ec:	1c21      	adds	r1, r4, #0
  3227ee:	f00d f981 	bl	32faf4 <_ZN14Transformation11SetPositionERKN6glitch4core8vector3dIfEE>
  3227f2:	bd70      	pop	{r4, r5, r6, pc}
