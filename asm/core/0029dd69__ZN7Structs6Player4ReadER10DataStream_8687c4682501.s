/* _ZN7Structs6Player4ReadER10DataStream
 * Structs::Player::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67032
 * Address: 0x0029dd69  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:world
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67032
 * Status: analysis listing
 */

0029dd68 <_ZN7Structs6Player4ReadER10DataStream>:
  29dd68:	b570      	push	{r4, r5, r6, lr}
  29dd6a:	1c0d      	adds	r5, r1, #0
  29dd6c:	1c04      	adds	r4, r0, #0
  29dd6e:	f7ff ffd5 	bl	29dd1c <_ZN7Structs9Character4ReadER10DataStream>
  29dd72:	1c28      	adds	r0, r5, #0
  29dd74:	f0cb fc96 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29dd78:	6620      	str	r0, [r4, #96]
  29dd7a:	1c28      	adds	r0, r5, #0
  29dd7c:	f0cb fc72 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dd80:	6660      	str	r0, [r4, #100]
  29dd82:	1c28      	adds	r0, r5, #0
  29dd84:	f0cb fc8e 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29dd88:	66a0      	str	r0, [r4, #104]
  29dd8a:	1c28      	adds	r0, r5, #0
  29dd8c:	f0cb fc6a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dd90:	66e0      	str	r0, [r4, #108]
  29dd92:	bd70      	pop	{r4, r5, r6, pc}
