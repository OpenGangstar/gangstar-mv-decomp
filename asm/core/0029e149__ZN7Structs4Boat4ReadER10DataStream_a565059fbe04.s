/* _ZN7Structs4Boat4ReadER10DataStream
 * Structs::Boat::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72155
 * Address: 0x0029e149  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:world
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72155
 * Status: analysis listing
 */

0029e148 <_ZN7Structs4Boat4ReadER10DataStream>:
  29e148:	b570      	push	{r4, r5, r6, lr}
  29e14a:	1c0d      	adds	r5, r1, #0
  29e14c:	1c04      	adds	r4, r0, #0
  29e14e:	f7ff ff13 	bl	29df78 <_ZN7Structs7Vehicle4ReadER10DataStream>
  29e152:	1c28      	adds	r0, r5, #0
  29e154:	f0cb fbf2 	bl	36993c <_ZN10DataStream11ReadBooleanEv>
  29e158:	23ec      	movs	r3, #236
  29e15a:	54e0      	strb	r0, [r4, r3]
  29e15c:	1c28      	adds	r0, r5, #0
  29e15e:	f0cb fa81 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e162:	23f0      	movs	r3, #240
  29e164:	50e0      	str	r0, [r4, r3]
  29e166:	1c28      	adds	r0, r5, #0
  29e168:	f0cb fa7c 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e16c:	23f4      	movs	r3, #244
  29e16e:	50e0      	str	r0, [r4, r3]
  29e170:	1c28      	adds	r0, r5, #0
  29e172:	f0cb fa77 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e176:	23f8      	movs	r3, #248
  29e178:	50e0      	str	r0, [r4, r3]
  29e17a:	bd70      	pop	{r4, r5, r6, pc}
