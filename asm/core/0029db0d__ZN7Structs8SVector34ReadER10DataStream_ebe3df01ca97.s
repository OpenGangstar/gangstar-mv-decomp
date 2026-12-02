/* _ZN7Structs8SVector34ReadER10DataStream
 * Structs::SVector3::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70962
 * Address: 0x0029db0d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:world
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70962
 * Status: analysis listing
 */

0029db0c <_ZN7Structs8SVector34ReadER10DataStream>:
  29db0c:	b570      	push	{r4, r5, r6, lr}
  29db0e:	1c04      	adds	r4, r0, #0
  29db10:	1c08      	adds	r0, r1, #0
  29db12:	1c0d      	adds	r5, r1, #0
  29db14:	f0cb fda6 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29db18:	6020      	str	r0, [r4, #0]
  29db1a:	1c28      	adds	r0, r5, #0
  29db1c:	f0cb fda2 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29db20:	6060      	str	r0, [r4, #4]
  29db22:	1c28      	adds	r0, r5, #0
  29db24:	f0cb fd9e 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29db28:	60a0      	str	r0, [r4, #8]
  29db2a:	bd70      	pop	{r4, r5, r6, pc}
