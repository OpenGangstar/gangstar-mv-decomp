/* _ZN7Structs6Weapon4ReadER10DataStream
 * Structs::Weapon::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62873
 * Address: 0x0029e17d  Size: 0xb6
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:world
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62873
 * Status: analysis listing
 */

0029e17c <_ZN7Structs6Weapon4ReadER10DataStream>:
  29e17c:	b570      	push	{r4, r5, r6, lr}
  29e17e:	1c0d      	adds	r5, r1, #0
  29e180:	1c04      	adds	r4, r0, #0
  29e182:	f7ff fce7 	bl	29db54 <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  29e186:	1c28      	adds	r0, r5, #0
  29e188:	f0cb fa6c 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e18c:	6420      	str	r0, [r4, #64]
  29e18e:	1c28      	adds	r0, r5, #0
  29e190:	f0cb fa68 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e194:	6460      	str	r0, [r4, #68]
  29e196:	1c28      	adds	r0, r5, #0
  29e198:	f0cb fa64 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e19c:	64a0      	str	r0, [r4, #72]
  29e19e:	1c28      	adds	r0, r5, #0
  29e1a0:	f0cb fa60 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e1a4:	64e0      	str	r0, [r4, #76]
  29e1a6:	1c28      	adds	r0, r5, #0
  29e1a8:	f0cb fa5c 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e1ac:	6520      	str	r0, [r4, #80]
  29e1ae:	1c28      	adds	r0, r5, #0
  29e1b0:	f0cb fa58 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e1b4:	6560      	str	r0, [r4, #84]
  29e1b6:	1c28      	adds	r0, r5, #0
  29e1b8:	f0cb fa54 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e1bc:	65a0      	str	r0, [r4, #88]
  29e1be:	1c28      	adds	r0, r5, #0
  29e1c0:	f0cb fa50 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e1c4:	65e0      	str	r0, [r4, #92]
  29e1c6:	1c28      	adds	r0, r5, #0
  29e1c8:	f0cb fa4c 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e1cc:	6620      	str	r0, [r4, #96]
  29e1ce:	1c28      	adds	r0, r5, #0
  29e1d0:	f0cb fb80 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  29e1d4:	6660      	str	r0, [r4, #100]
  29e1d6:	1c28      	adds	r0, r5, #0
  29e1d8:	f0cb fbb0 	bl	36993c <_ZN10DataStream11ReadBooleanEv>
  29e1dc:	2368      	movs	r3, #104
  29e1de:	54e0      	strb	r0, [r4, r3]
  29e1e0:	1c28      	adds	r0, r5, #0
  29e1e2:	f0cb fbab 	bl	36993c <_ZN10DataStream11ReadBooleanEv>
  29e1e6:	2369      	movs	r3, #105
  29e1e8:	54e0      	strb	r0, [r4, r3]
  29e1ea:	1c28      	adds	r0, r5, #0
  29e1ec:	f0cb fba6 	bl	36993c <_ZN10DataStream11ReadBooleanEv>
  29e1f0:	236a      	movs	r3, #106
  29e1f2:	54e0      	strb	r0, [r4, r3]
  29e1f4:	1c28      	adds	r0, r5, #0
  29e1f6:	f0cb fba1 	bl	36993c <_ZN10DataStream11ReadBooleanEv>
  29e1fa:	236b      	movs	r3, #107
  29e1fc:	54e0      	strb	r0, [r4, r3]
  29e1fe:	1c28      	adds	r0, r5, #0
  29e200:	f0cb fa30 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e204:	66e0      	str	r0, [r4, #108]
  29e206:	1c28      	adds	r0, r5, #0
  29e208:	f0cb fa2c 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e20c:	6720      	str	r0, [r4, #112]
  29e20e:	1c28      	adds	r0, r5, #0
  29e210:	f0cb fa28 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e214:	6760      	str	r0, [r4, #116]
  29e216:	1c28      	adds	r0, r5, #0
  29e218:	f0cb fa24 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e21c:	67a0      	str	r0, [r4, #120]
  29e21e:	1c28      	adds	r0, r5, #0
  29e220:	f0cb fa20 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e224:	67e0      	str	r0, [r4, #124]
  29e226:	1c28      	adds	r0, r5, #0
  29e228:	f0cb fa1c 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e22c:	2380      	movs	r3, #128
  29e22e:	50e0      	str	r0, [r4, r3]
  29e230:	bd70      	pop	{r4, r5, r6, pc}
