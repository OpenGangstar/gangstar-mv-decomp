/* _ZN7Structs6Rocket4ReadER10DataStream
 * Structs::Rocket::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61485
 * Address: 0x0029dc01  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:world
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61485
 * Status: analysis listing
 */

0029dc00 <_ZN7Structs6Rocket4ReadER10DataStream>:
  29dc00:	b570      	push	{r4, r5, r6, lr}
  29dc02:	1c0d      	adds	r5, r1, #0
  29dc04:	1c04      	adds	r4, r0, #0
  29dc06:	f7ff ffa5 	bl	29db54 <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  29dc0a:	1c28      	adds	r0, r5, #0
  29dc0c:	f0cb fd2a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dc10:	6420      	str	r0, [r4, #64]
  29dc12:	1c28      	adds	r0, r5, #0
  29dc14:	f0cb fd26 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dc18:	6460      	str	r0, [r4, #68]
  29dc1a:	1c28      	adds	r0, r5, #0
  29dc1c:	f0cb fd22 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dc20:	64a0      	str	r0, [r4, #72]
  29dc22:	1c28      	adds	r0, r5, #0
  29dc24:	f0cb fd1e 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dc28:	64e0      	str	r0, [r4, #76]
  29dc2a:	1c28      	adds	r0, r5, #0
  29dc2c:	f0cb fd1a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dc30:	6520      	str	r0, [r4, #80]
  29dc32:	1c28      	adds	r0, r5, #0
  29dc34:	f0cb fd16 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dc38:	6560      	str	r0, [r4, #84]
  29dc3a:	1c28      	adds	r0, r5, #0
  29dc3c:	f0cb fd12 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dc40:	65a0      	str	r0, [r4, #88]
  29dc42:	bd70      	pop	{r4, r5, r6, pc}
