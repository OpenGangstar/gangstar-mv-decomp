/* _ZN8SaveGame11BlockWeapon4ReadEP10DataStream
 * SaveGame::BlockWeapon::Read(DataStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62491
 * Address: 0x002cb61d  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62491
 * Status: analysis listing
 */

002cb61c <_ZN8SaveGame11BlockWeapon4ReadEP10DataStream>:
  2cb61c:	b570      	push	{r4, r5, r6, lr}
  2cb61e:	1c0d      	adds	r5, r1, #0
  2cb620:	1c04      	adds	r4, r0, #0
  2cb622:	f7ff f9d9 	bl	2ca9d8 <_ZN11Persistence5Block4ReadEP10DataStream>
  2cb626:	1c28      	adds	r0, r5, #0
  2cb628:	f09e f81c 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2cb62c:	60e0      	str	r0, [r4, #12]
  2cb62e:	1c28      	adds	r0, r5, #0
  2cb630:	f09e f818 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2cb634:	6160      	str	r0, [r4, #20]
  2cb636:	1c28      	adds	r0, r5, #0
  2cb638:	f09e f814 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2cb63c:	61a0      	str	r0, [r4, #24]
  2cb63e:	1c28      	adds	r0, r5, #0
  2cb640:	f09e f810 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2cb644:	6120      	str	r0, [r4, #16]
  2cb646:	1c28      	adds	r0, r5, #0
  2cb648:	f09e f970 	bl	36992c <_ZN10DataStream8ReadByteEv>
  2cb64c:	7720      	strb	r0, [r4, #28]
  2cb64e:	bd70      	pop	{r4, r5, r6, pc}
