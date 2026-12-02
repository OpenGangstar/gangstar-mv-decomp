/* _ZN7Structs4Item4ReadER10DataStream
 * Structs::Item::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62026
 * Address: 0x0029dbdd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:world
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62026
 * Status: analysis listing
 */

0029dbdc <_ZN7Structs4Item4ReadER10DataStream>:
  29dbdc:	b570      	push	{r4, r5, r6, lr}
  29dbde:	1c0d      	adds	r5, r1, #0
  29dbe0:	1c04      	adds	r4, r0, #0
  29dbe2:	f7ff ffed 	bl	29dbc0 <_ZN7Structs6Marker4ReadER10DataStream>
  29dbe6:	1c28      	adds	r0, r5, #0
  29dbe8:	f0cb fd3c 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dbec:	64a0      	str	r0, [r4, #72]
  29dbee:	1c28      	adds	r0, r5, #0
  29dbf0:	f0cb fd38 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dbf4:	64e0      	str	r0, [r4, #76]
  29dbf6:	1c28      	adds	r0, r5, #0
  29dbf8:	f0cb fd34 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dbfc:	6520      	str	r0, [r4, #80]
  29dbfe:	bd70      	pop	{r4, r5, r6, pc}
