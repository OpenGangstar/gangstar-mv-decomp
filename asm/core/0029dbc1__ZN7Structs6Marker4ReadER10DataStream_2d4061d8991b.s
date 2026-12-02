/* _ZN7Structs6Marker4ReadER10DataStream
 * Structs::Marker::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54128
 * Address: 0x0029dbc1  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:world
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54128
 * Status: analysis listing
 */

0029dbc0 <_ZN7Structs6Marker4ReadER10DataStream>:
  29dbc0:	b570      	push	{r4, r5, r6, lr}
  29dbc2:	1c0d      	adds	r5, r1, #0
  29dbc4:	1c04      	adds	r4, r0, #0
  29dbc6:	f7ff ffc5 	bl	29db54 <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  29dbca:	1c28      	adds	r0, r5, #0
  29dbcc:	f0cb fd4a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dbd0:	6420      	str	r0, [r4, #64]
  29dbd2:	1c28      	adds	r0, r5, #0
  29dbd4:	f0cb fd46 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dbd8:	6460      	str	r0, [r4, #68]
  29dbda:	bd70      	pop	{r4, r5, r6, pc}
