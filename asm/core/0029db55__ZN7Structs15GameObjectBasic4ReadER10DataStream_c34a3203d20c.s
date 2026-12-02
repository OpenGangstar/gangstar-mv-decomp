/* _ZN7Structs15GameObjectBasic4ReadER10DataStream
 * Structs::GameObjectBasic::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69367
 * Address: 0x0029db55  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:world
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69367
 * Status: analysis listing
 */

0029db54 <_ZN7Structs15GameObjectBasic4ReadER10DataStream>:
  29db54:	b570      	push	{r4, r5, r6, lr}
  29db56:	1c04      	adds	r4, r0, #0
  29db58:	1c08      	adds	r0, r1, #0
  29db5a:	1c0d      	adds	r5, r1, #0
  29db5c:	f0cb fd82 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29db60:	6020      	str	r0, [r4, #0]
  29db62:	1c28      	adds	r0, r5, #0
  29db64:	f0cb feb6 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  29db68:	6060      	str	r0, [r4, #4]
  29db6a:	1c28      	adds	r0, r5, #0
  29db6c:	f0cb fd7a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29db70:	60a0      	str	r0, [r4, #8]
  29db72:	1c28      	adds	r0, r5, #0
  29db74:	f0cb fd76 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29db78:	60e0      	str	r0, [r4, #12]
  29db7a:	1c28      	adds	r0, r5, #0
  29db7c:	f0cb fd72 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29db80:	6120      	str	r0, [r4, #16]
  29db82:	1c28      	adds	r0, r5, #0
  29db84:	f0cb fd6e 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29db88:	6160      	str	r0, [r4, #20]
  29db8a:	1c28      	adds	r0, r5, #0
  29db8c:	f0cb fea2 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  29db90:	61a0      	str	r0, [r4, #24]
  29db92:	1c28      	adds	r0, r5, #0
  29db94:	f0cb fe9e 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  29db98:	61e0      	str	r0, [r4, #28]
  29db9a:	1c28      	adds	r0, r5, #0
  29db9c:	f0cb fd62 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dba0:	6220      	str	r0, [r4, #32]
  29dba2:	1c20      	adds	r0, r4, #0
  29dba4:	1c29      	adds	r1, r5, #0
  29dba6:	3024      	adds	r0, #36
  29dba8:	f7ff ffb0 	bl	29db0c <_ZN7Structs8SVector34ReadER10DataStream>
  29dbac:	1c20      	adds	r0, r4, #0
  29dbae:	1c29      	adds	r1, r5, #0
  29dbb0:	3030      	adds	r0, #48
  29dbb2:	f7ff ffab 	bl	29db0c <_ZN7Structs8SVector34ReadER10DataStream>
  29dbb6:	1c28      	adds	r0, r5, #0
  29dbb8:	f0cb fd54 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dbbc:	63e0      	str	r0, [r4, #60]
  29dbbe:	bd70      	pop	{r4, r5, r6, pc}
