/* _ZN7Structs7Vehicle4ReadER10DataStream
 * Structs::Vehicle::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62443
 * Address: 0x0029df79  Size: 0x1d0
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:world
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62443
 * Status: analysis listing
 */

0029df78 <_ZN7Structs7Vehicle4ReadER10DataStream>:
  29df78:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  29df7a:	1c0d      	adds	r5, r1, #0
  29df7c:	1c04      	adds	r4, r0, #0
  29df7e:	f7ff fde9 	bl	29db54 <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  29df82:	1c28      	adds	r0, r5, #0
  29df84:	f0cb fb6e 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29df88:	6420      	str	r0, [r4, #64]
  29df8a:	1c28      	adds	r0, r5, #0
  29df8c:	f0cb fb6a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29df90:	6460      	str	r0, [r4, #68]
  29df92:	1c28      	adds	r0, r5, #0
  29df94:	f0cb fb66 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29df98:	64a0      	str	r0, [r4, #72]
  29df9a:	1c28      	adds	r0, r5, #0
  29df9c:	f0cb fb82 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29dfa0:	64e0      	str	r0, [r4, #76]
  29dfa2:	1c28      	adds	r0, r5, #0
  29dfa4:	f0cb fb5e 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dfa8:	6520      	str	r0, [r4, #80]
  29dfaa:	1c28      	adds	r0, r5, #0
  29dfac:	f0cb fb5a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dfb0:	6560      	str	r0, [r4, #84]
  29dfb2:	1c28      	adds	r0, r5, #0
  29dfb4:	f0cb fb56 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dfb8:	65a0      	str	r0, [r4, #88]
  29dfba:	1c28      	adds	r0, r5, #0
  29dfbc:	f0cb fb52 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dfc0:	65e0      	str	r0, [r4, #92]
  29dfc2:	1c28      	adds	r0, r5, #0
  29dfc4:	f0cb fb4e 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dfc8:	6620      	str	r0, [r4, #96]
  29dfca:	1c28      	adds	r0, r5, #0
  29dfcc:	f0cb fb4a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dfd0:	4e5b      	ldr	r6, [pc, #364]	(29e140 <_ZN7Structs7Vehicle4ReadER10DataStream+0x1c8>)
  29dfd2:	495c      	ldr	r1, [pc, #368]	(29e144 <_ZN7Structs7Vehicle4ReadER10DataStream+0x1cc>)
  29dfd4:	6660      	str	r0, [r4, #100]
  29dfd6:	447e      	add	r6, pc
  29dfd8:	2302      	movs	r3, #2
  29dfda:	0080      	lsls	r0, r0, #2
  29dfdc:	1871      	adds	r1, r6, r1
  29dfde:	22c2      	movs	r2, #194
  29dfe0:	f7e3 fa9e 	bl	281520 <_Z11CustomAllocjPKcii>
  29dfe4:	6e63      	ldr	r3, [r4, #100]
  29dfe6:	1c07      	adds	r7, r0, #0
  29dfe8:	66a0      	str	r0, [r4, #104]
  29dfea:	2b00      	cmp	r3, #0
  29dfec:	dd0b      	ble.n	29e006 <_ZN7Structs7Vehicle4ReadER10DataStream+0x8e>
  29dfee:	2600      	movs	r6, #0
  29dff0:	e000      	b.n	29dff4 <_ZN7Structs7Vehicle4ReadER10DataStream+0x7c>
  29dff2:	6ea7      	ldr	r7, [r4, #104]
  29dff4:	1c28      	adds	r0, r5, #0
  29dff6:	f0cb fb35 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dffa:	00b3      	lsls	r3, r6, #2
  29dffc:	51d8      	str	r0, [r3, r7]
  29dffe:	6e63      	ldr	r3, [r4, #100]
  29e000:	3601      	adds	r6, #1
  29e002:	42b3      	cmp	r3, r6
  29e004:	dcf5      	bgt.n	29dff2 <_ZN7Structs7Vehicle4ReadER10DataStream+0x7a>
  29e006:	1c28      	adds	r0, r5, #0
  29e008:	f0cb fb2c 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e00c:	66e0      	str	r0, [r4, #108]
  29e00e:	1c28      	adds	r0, r5, #0
  29e010:	f0cb fb28 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e014:	6720      	str	r0, [r4, #112]
  29e016:	1c28      	adds	r0, r5, #0
  29e018:	f0cb fb44 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29e01c:	6760      	str	r0, [r4, #116]
  29e01e:	1c28      	adds	r0, r5, #0
  29e020:	f0cb fb40 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29e024:	67a0      	str	r0, [r4, #120]
  29e026:	1c28      	adds	r0, r5, #0
  29e028:	f0cb fb1c 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e02c:	67e0      	str	r0, [r4, #124]
  29e02e:	1c28      	adds	r0, r5, #0
  29e030:	f0cb fb38 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29e034:	2380      	movs	r3, #128
  29e036:	50e0      	str	r0, [r4, r3]
  29e038:	1c28      	adds	r0, r5, #0
  29e03a:	f0cb fb13 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e03e:	2384      	movs	r3, #132
  29e040:	50e0      	str	r0, [r4, r3]
  29e042:	1c28      	adds	r0, r5, #0
  29e044:	f0cb fb0e 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e048:	2388      	movs	r3, #136
  29e04a:	50e0      	str	r0, [r4, r3]
  29e04c:	1c28      	adds	r0, r5, #0
  29e04e:	f0cb fc41 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  29e052:	238c      	movs	r3, #140
  29e054:	50e0      	str	r0, [r4, r3]
  29e056:	1c28      	adds	r0, r5, #0
  29e058:	f0cb fb04 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e05c:	2390      	movs	r3, #144
  29e05e:	50e0      	str	r0, [r4, r3]
  29e060:	1c28      	adds	r0, r5, #0
  29e062:	f0cb faff 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e066:	2394      	movs	r3, #148
  29e068:	50e0      	str	r0, [r4, r3]
  29e06a:	1c28      	adds	r0, r5, #0
  29e06c:	f0cb fc66 	bl	36993c <_ZN10DataStream11ReadBooleanEv>
  29e070:	2398      	movs	r3, #152
  29e072:	54e0      	strb	r0, [r4, r3]
  29e074:	1c28      	adds	r0, r5, #0
  29e076:	f0cb faf5 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e07a:	239c      	movs	r3, #156
  29e07c:	50e0      	str	r0, [r4, r3]
  29e07e:	1c28      	adds	r0, r5, #0
  29e080:	f0cb faf0 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e084:	23a0      	movs	r3, #160
  29e086:	50e0      	str	r0, [r4, r3]
  29e088:	1c28      	adds	r0, r5, #0
  29e08a:	f0cb faeb 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e08e:	23a4      	movs	r3, #164
  29e090:	50e0      	str	r0, [r4, r3]
  29e092:	1c28      	adds	r0, r5, #0
  29e094:	f0cb fae6 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e098:	23a8      	movs	r3, #168
  29e09a:	50e0      	str	r0, [r4, r3]
  29e09c:	1c28      	adds	r0, r5, #0
  29e09e:	f0cb fae1 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e0a2:	23ac      	movs	r3, #172
  29e0a4:	50e0      	str	r0, [r4, r3]
  29e0a6:	1c28      	adds	r0, r5, #0
  29e0a8:	f0cb fadc 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e0ac:	23b0      	movs	r3, #176
  29e0ae:	50e0      	str	r0, [r4, r3]
  29e0b0:	1c28      	adds	r0, r5, #0
  29e0b2:	f0cb fad7 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e0b6:	23b4      	movs	r3, #180
  29e0b8:	50e0      	str	r0, [r4, r3]
  29e0ba:	1c28      	adds	r0, r5, #0
  29e0bc:	f0cb fc0a 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  29e0c0:	23b8      	movs	r3, #184
  29e0c2:	50e0      	str	r0, [r4, r3]
  29e0c4:	1c28      	adds	r0, r5, #0
  29e0c6:	f0cb facd 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e0ca:	23bc      	movs	r3, #188
  29e0cc:	50e0      	str	r0, [r4, r3]
  29e0ce:	1c28      	adds	r0, r5, #0
  29e0d0:	f0cb fae8 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29e0d4:	23c0      	movs	r3, #192
  29e0d6:	50e0      	str	r0, [r4, r3]
  29e0d8:	1c28      	adds	r0, r5, #0
  29e0da:	f0cb fae3 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29e0de:	23c4      	movs	r3, #196
  29e0e0:	50e0      	str	r0, [r4, r3]
  29e0e2:	1c28      	adds	r0, r5, #0
  29e0e4:	f0cb fade 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29e0e8:	23c8      	movs	r3, #200
  29e0ea:	50e0      	str	r0, [r4, r3]
  29e0ec:	1c28      	adds	r0, r5, #0
  29e0ee:	f0cb fad9 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29e0f2:	23cc      	movs	r3, #204
  29e0f4:	50e0      	str	r0, [r4, r3]
  29e0f6:	1c28      	adds	r0, r5, #0
  29e0f8:	f0cb fad4 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29e0fc:	23d0      	movs	r3, #208
  29e0fe:	50e0      	str	r0, [r4, r3]
  29e100:	1c28      	adds	r0, r5, #0
  29e102:	f0cb facf 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29e106:	23d4      	movs	r3, #212
  29e108:	50e0      	str	r0, [r4, r3]
  29e10a:	1c28      	adds	r0, r5, #0
  29e10c:	f0cb faca 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29e110:	23d8      	movs	r3, #216
  29e112:	50e0      	str	r0, [r4, r3]
  29e114:	1c28      	adds	r0, r5, #0
  29e116:	f0cb fac5 	bl	3696a4 <_ZN10DataStream9ReadFloatEv>
  29e11a:	23dc      	movs	r3, #220
  29e11c:	50e0      	str	r0, [r4, r3]
  29e11e:	1c28      	adds	r0, r5, #0
  29e120:	f0cb faa0 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e124:	23e0      	movs	r3, #224
  29e126:	50e0      	str	r0, [r4, r3]
  29e128:	1c28      	adds	r0, r5, #0
  29e12a:	f0cb fa9b 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e12e:	23e4      	movs	r3, #228
  29e130:	50e0      	str	r0, [r4, r3]
  29e132:	1c28      	adds	r0, r5, #0
  29e134:	f0cb fa96 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29e138:	23e8      	movs	r3, #232
  29e13a:	50e0      	str	r0, [r4, r3]
  29e13c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  29e13e:	46c0      	nop			(mov r8, r8)
  29e140:	003d5bae 	.word	0x003d5bae
  29e144:	fff45690 	.word	0xfff45690
