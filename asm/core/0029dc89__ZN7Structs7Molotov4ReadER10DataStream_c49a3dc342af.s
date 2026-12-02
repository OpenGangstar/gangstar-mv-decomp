/* _ZN7Structs7Molotov4ReadER10DataStream
 * Structs::Molotov::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52169
 * Address: 0x0029dc89  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:world
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52169
 * Status: analysis listing
 */

0029dc88 <_ZN7Structs7Molotov4ReadER10DataStream>:
  29dc88:	b570      	push	{r4, r5, r6, lr}
  29dc8a:	1c0d      	adds	r5, r1, #0
  29dc8c:	1c04      	adds	r4, r0, #0
  29dc8e:	f7ff ff61 	bl	29db54 <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  29dc92:	1c28      	adds	r0, r5, #0
  29dc94:	f0cb fce6 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dc98:	6420      	str	r0, [r4, #64]
  29dc9a:	1c28      	adds	r0, r5, #0
  29dc9c:	f0cb fce2 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dca0:	6460      	str	r0, [r4, #68]
  29dca2:	1c28      	adds	r0, r5, #0
  29dca4:	f0cb fcde 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dca8:	64a0      	str	r0, [r4, #72]
  29dcaa:	1c28      	adds	r0, r5, #0
  29dcac:	f0cb fcda 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dcb0:	64e0      	str	r0, [r4, #76]
  29dcb2:	1c28      	adds	r0, r5, #0
  29dcb4:	f0cb fcd6 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dcb8:	6520      	str	r0, [r4, #80]
  29dcba:	1c28      	adds	r0, r5, #0
  29dcbc:	f0cb fcd2 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dcc0:	6560      	str	r0, [r4, #84]
  29dcc2:	1c28      	adds	r0, r5, #0
  29dcc4:	f0cb fcce 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dcc8:	65a0      	str	r0, [r4, #88]
  29dcca:	bd70      	pop	{r4, r5, r6, pc}
