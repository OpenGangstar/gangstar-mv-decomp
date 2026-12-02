/* _ZN7Structs10Checkpoint4ReadER10DataStream
 * Structs::Checkpoint::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64364
 * Address: 0x0029e235  Size: 0x2e
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:world
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64364
 * Status: analysis listing
 */

0029e234 <_ZN7Structs10Checkpoint4ReadER10DataStream>:
  29e234:	b570      	push	{r4, r5, r6, lr}
  29e236:	1c0d      	adds	r5, r1, #0
  29e238:	1c04      	adds	r4, r0, #0
  29e23a:	f7ff fcc1 	bl	29dbc0 <_ZN7Structs6Marker4ReadER10DataStream>
  29e23e:	1c28      	adds	r0, r5, #0
  29e240:	f0cb fa10 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e244:	64a0      	str	r0, [r4, #72]
  29e246:	1c28      	adds	r0, r5, #0
  29e248:	f0cb fa0c 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e24c:	64e0      	str	r0, [r4, #76]
  29e24e:	1c28      	adds	r0, r5, #0
  29e250:	f0cb fa08 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e254:	6520      	str	r0, [r4, #80]
  29e256:	1c28      	adds	r0, r5, #0
  29e258:	f0cb fb70 	bl	36993c <_ZN10DataStream11ReadBooleanEv>
  29e25c:	2354      	movs	r3, #84
  29e25e:	54e0      	strb	r0, [r4, r3]
  29e260:	bd70      	pop	{r4, r5, r6, pc}
