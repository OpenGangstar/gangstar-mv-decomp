/* _ZN7Structs3NPC4ReadER10DataStream
 * Structs::NPC::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69726
 * Address: 0x0029de31  Size: 0xf0
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:world
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69726
 * Status: analysis listing
 */

0029de30 <_ZN7Structs3NPC4ReadER10DataStream>:
  29de30:	b570      	push	{r4, r5, r6, lr}
  29de32:	1c0d      	adds	r5, r1, #0
  29de34:	1c04      	adds	r4, r0, #0
  29de36:	f7ff fe8d 	bl	29db54 <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  29de3a:	1c28      	adds	r0, r5, #0
  29de3c:	f0cb fc12 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29de40:	6420      	str	r0, [r4, #64]
  29de42:	1c28      	adds	r0, r5, #0
  29de44:	f0cb fc0e 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29de48:	6460      	str	r0, [r4, #68]
  29de4a:	1c28      	adds	r0, r5, #0
  29de4c:	f0cb fc0a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29de50:	64a0      	str	r0, [r4, #72]
  29de52:	1c28      	adds	r0, r5, #0
  29de54:	f0cb fc06 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29de58:	64e0      	str	r0, [r4, #76]
  29de5a:	1c28      	adds	r0, r5, #0
  29de5c:	f0cb fc02 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29de60:	6520      	str	r0, [r4, #80]
  29de62:	1c28      	adds	r0, r5, #0
  29de64:	f0cb fbfe 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29de68:	6560      	str	r0, [r4, #84]
  29de6a:	1c28      	adds	r0, r5, #0
  29de6c:	f0cb fd32 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  29de70:	65a0      	str	r0, [r4, #88]
  29de72:	1c28      	adds	r0, r5, #0
  29de74:	f0cb fbf6 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29de78:	65e0      	str	r0, [r4, #92]
  29de7a:	1c28      	adds	r0, r5, #0
  29de7c:	f0cb fc12 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29de80:	6620      	str	r0, [r4, #96]
  29de82:	1c28      	adds	r0, r5, #0
  29de84:	f0cb fbee 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29de88:	6660      	str	r0, [r4, #100]
  29de8a:	1c28      	adds	r0, r5, #0
  29de8c:	f0cb fc0a 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29de90:	66a0      	str	r0, [r4, #104]
  29de92:	1c28      	adds	r0, r5, #0
  29de94:	f0cb fbe6 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29de98:	66e0      	str	r0, [r4, #108]
  29de9a:	1c28      	adds	r0, r5, #0
  29de9c:	f0cb fc02 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29dea0:	6720      	str	r0, [r4, #112]
  29dea2:	1c28      	adds	r0, r5, #0
  29dea4:	f0cb fbfe 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29dea8:	6760      	str	r0, [r4, #116]
  29deaa:	1c28      	adds	r0, r5, #0
  29deac:	f0cb fbfa 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29deb0:	67a0      	str	r0, [r4, #120]
  29deb2:	1c28      	adds	r0, r5, #0
  29deb4:	f0cb fbf6 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29deb8:	67e0      	str	r0, [r4, #124]
  29deba:	1c28      	adds	r0, r5, #0
  29debc:	f0cb fbd2 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dec0:	2380      	movs	r3, #128
  29dec2:	50e0      	str	r0, [r4, r3]
  29dec4:	1c28      	adds	r0, r5, #0
  29dec6:	f0cb fbcd 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29deca:	2384      	movs	r3, #132
  29decc:	50e0      	str	r0, [r4, r3]
  29dece:	1c28      	adds	r0, r5, #0
  29ded0:	f0cb fbe8 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29ded4:	2388      	movs	r3, #136
  29ded6:	50e0      	str	r0, [r4, r3]
  29ded8:	1c28      	adds	r0, r5, #0
  29deda:	f0cb fbc3 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dede:	238c      	movs	r3, #140
  29dee0:	50e0      	str	r0, [r4, r3]
  29dee2:	1c28      	adds	r0, r5, #0
  29dee4:	f0cb fbde 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29dee8:	2390      	movs	r3, #144
  29deea:	50e0      	str	r0, [r4, r3]
  29deec:	1c28      	adds	r0, r5, #0
  29deee:	f0cb fbb9 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29def2:	2394      	movs	r3, #148
  29def4:	50e0      	str	r0, [r4, r3]
  29def6:	1c28      	adds	r0, r5, #0
  29def8:	f0cb fbb4 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29defc:	2398      	movs	r3, #152
  29defe:	50e0      	str	r0, [r4, r3]
  29df00:	1c28      	adds	r0, r5, #0
  29df02:	f0cb fbaf 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29df06:	239c      	movs	r3, #156
  29df08:	50e0      	str	r0, [r4, r3]
  29df0a:	1c28      	adds	r0, r5, #0
  29df0c:	f0cb fbaa 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29df10:	23a0      	movs	r3, #160
  29df12:	50e0      	str	r0, [r4, r3]
  29df14:	1c28      	adds	r0, r5, #0
  29df16:	f0cb fba5 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29df1a:	23a4      	movs	r3, #164
  29df1c:	50e0      	str	r0, [r4, r3]
  29df1e:	bd70      	pop	{r4, r5, r6, pc}
