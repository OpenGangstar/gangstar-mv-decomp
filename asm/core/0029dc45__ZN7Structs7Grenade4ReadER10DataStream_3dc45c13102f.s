/* _ZN7Structs7Grenade4ReadER10DataStream
 * Structs::Grenade::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46245
 * Address: 0x0029dc45  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:world
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46245
 * Status: analysis listing
 */

0029dc44 <_ZN7Structs7Grenade4ReadER10DataStream>:
  29dc44:	b570      	push	{r4, r5, r6, lr}
  29dc46:	1c0d      	adds	r5, r1, #0
  29dc48:	1c04      	adds	r4, r0, #0
  29dc4a:	f7ff ff83 	bl	29db54 <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  29dc4e:	1c28      	adds	r0, r5, #0
  29dc50:	f0cb fd08 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dc54:	6420      	str	r0, [r4, #64]
  29dc56:	1c28      	adds	r0, r5, #0
  29dc58:	f0cb fd04 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dc5c:	6460      	str	r0, [r4, #68]
  29dc5e:	1c28      	adds	r0, r5, #0
  29dc60:	f0cb fd00 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dc64:	64a0      	str	r0, [r4, #72]
  29dc66:	1c28      	adds	r0, r5, #0
  29dc68:	f0cb fcfc 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dc6c:	64e0      	str	r0, [r4, #76]
  29dc6e:	1c28      	adds	r0, r5, #0
  29dc70:	f0cb fcf8 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dc74:	6520      	str	r0, [r4, #80]
  29dc76:	1c28      	adds	r0, r5, #0
  29dc78:	f0cb fcf4 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dc7c:	6560      	str	r0, [r4, #84]
  29dc7e:	1c28      	adds	r0, r5, #0
  29dc80:	f0cb fcf0 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dc84:	65a0      	str	r0, [r4, #88]
  29dc86:	bd70      	pop	{r4, r5, r6, pc}
