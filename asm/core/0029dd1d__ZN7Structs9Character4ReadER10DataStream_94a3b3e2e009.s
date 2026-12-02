/* _ZN7Structs9Character4ReadER10DataStream
 * Structs::Character::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62914
 * Address: 0x0029dd1d  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:world
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62914
 * Status: analysis listing
 */

0029dd1c <_ZN7Structs9Character4ReadER10DataStream>:
  29dd1c:	b570      	push	{r4, r5, r6, lr}
  29dd1e:	1c0d      	adds	r5, r1, #0
  29dd20:	1c04      	adds	r4, r0, #0
  29dd22:	f7ff ff17 	bl	29db54 <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  29dd26:	1c28      	adds	r0, r5, #0
  29dd28:	f0cb fc9c 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dd2c:	6420      	str	r0, [r4, #64]
  29dd2e:	1c28      	adds	r0, r5, #0
  29dd30:	f0cb fc98 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dd34:	6460      	str	r0, [r4, #68]
  29dd36:	1c28      	adds	r0, r5, #0
  29dd38:	f0cb fc94 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dd3c:	64a0      	str	r0, [r4, #72]
  29dd3e:	1c28      	adds	r0, r5, #0
  29dd40:	f0cb fc90 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dd44:	64e0      	str	r0, [r4, #76]
  29dd46:	1c28      	adds	r0, r5, #0
  29dd48:	f0cb fc8c 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dd4c:	6520      	str	r0, [r4, #80]
  29dd4e:	1c28      	adds	r0, r5, #0
  29dd50:	f0cb fc88 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dd54:	6560      	str	r0, [r4, #84]
  29dd56:	1c28      	adds	r0, r5, #0
  29dd58:	f0cb fc84 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dd5c:	65a0      	str	r0, [r4, #88]
  29dd5e:	1c28      	adds	r0, r5, #0
  29dd60:	f0cb fc80 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dd64:	65e0      	str	r0, [r4, #92]
  29dd66:	bd70      	pop	{r4, r5, r6, pc}
