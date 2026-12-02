/* _ZN7Structs6SColor4ReadER10DataStream
 * Structs::SColor::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56779
 * Address: 0x0029db2d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:world
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56779
 * Status: analysis listing
 */

0029db2c <_ZN7Structs6SColor4ReadER10DataStream>:
  29db2c:	b570      	push	{r4, r5, r6, lr}
  29db2e:	1c04      	adds	r4, r0, #0
  29db30:	1c08      	adds	r0, r1, #0
  29db32:	1c0d      	adds	r5, r1, #0
  29db34:	f0cb fd96 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29db38:	6020      	str	r0, [r4, #0]
  29db3a:	1c28      	adds	r0, r5, #0
  29db3c:	f0cb fd92 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29db40:	6060      	str	r0, [r4, #4]
  29db42:	1c28      	adds	r0, r5, #0
  29db44:	f0cb fd8e 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29db48:	60a0      	str	r0, [r4, #8]
  29db4a:	1c28      	adds	r0, r5, #0
  29db4c:	f0cb fd8a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29db50:	60e0      	str	r0, [r4, #12]
  29db52:	bd70      	pop	{r4, r5, r6, pc}
