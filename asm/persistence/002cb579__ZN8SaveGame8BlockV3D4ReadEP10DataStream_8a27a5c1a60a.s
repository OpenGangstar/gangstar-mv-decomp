/* _ZN8SaveGame8BlockV3D4ReadEP10DataStream
 * SaveGame::BlockV3D::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53259
 * Address: 0x002cb579  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53259
 * Status: analysis listing
 */

002cb578 <_ZN8SaveGame8BlockV3D4ReadEP10DataStream>:
  2cb578:	b570      	push	{r4, r5, r6, lr}
  2cb57a:	1c0d      	adds	r5, r1, #0
  2cb57c:	1c04      	adds	r4, r0, #0
  2cb57e:	f7ff fa2b 	bl	2ca9d8 <_ZN11Persistence5Block4ReadEP10DataStream>
  2cb582:	1c28      	adds	r0, r5, #0
  2cb584:	f09e f88e 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  2cb588:	60e0      	str	r0, [r4, #12]
  2cb58a:	1c28      	adds	r0, r5, #0
  2cb58c:	f09e f88a 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  2cb590:	6120      	str	r0, [r4, #16]
  2cb592:	1c28      	adds	r0, r5, #0
  2cb594:	f09e f886 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  2cb598:	6160      	str	r0, [r4, #20]
  2cb59a:	bd70      	pop	{r4, r5, r6, pc}
