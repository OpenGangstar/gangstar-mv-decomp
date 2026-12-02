/* _ZN8SaveGame9BlockAmmo4ReadEP10DataStream
 * SaveGame::BlockAmmo::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60158
 * Address: 0x002cb5c1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60158
 * Status: analysis listing
 */

002cb5c0 <_ZN8SaveGame9BlockAmmo4ReadEP10DataStream>:
  2cb5c0:	b570      	push	{r4, r5, r6, lr}
  2cb5c2:	1c0d      	adds	r5, r1, #0
  2cb5c4:	1c04      	adds	r4, r0, #0
  2cb5c6:	f7ff fa07 	bl	2ca9d8 <_ZN11Persistence5Block4ReadEP10DataStream>
  2cb5ca:	1c28      	adds	r0, r5, #0
  2cb5cc:	f09e f84a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2cb5d0:	60e0      	str	r0, [r4, #12]
  2cb5d2:	1c28      	adds	r0, r5, #0
  2cb5d4:	f09e f846 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2cb5d8:	6120      	str	r0, [r4, #16]
  2cb5da:	1c28      	adds	r0, r5, #0
  2cb5dc:	f09e f842 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2cb5e0:	6160      	str	r0, [r4, #20]
  2cb5e2:	bd70      	pop	{r4, r5, r6, pc}
