/* _ZN7Structs16CharacterSoundFX4ReadER10DataStream
 * Structs::CharacterSoundFX::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66794
 * Address: 0x0036c02d  Size: 0x528
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:audio
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66794
 * Status: analysis listing
 */

0036c02c <_ZN7Structs16CharacterSoundFX4ReadER10DataStream>:
  36c02c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36c02e:	465f      	mov	r7, fp
  36c030:	4656      	mov	r6, sl
  36c032:	464d      	mov	r5, r9
  36c034:	4644      	mov	r4, r8
  36c036:	b4f0      	push	{r4, r5, r6, r7}
  36c038:	4ad2      	ldr	r2, [pc, #840]	(36c384 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x358>)
  36c03a:	1c04      	adds	r4, r0, #0
  36c03c:	1c08      	adds	r0, r1, #0
  36c03e:	4691      	mov	r9, r2
  36c040:	1c0d      	adds	r5, r1, #0
  36c042:	f7fd fb0f 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c046:	4bd0      	ldr	r3, [pc, #832]	(36c388 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x35c>)
  36c048:	44f9      	add	r9, pc
  36c04a:	4649      	mov	r1, r9
  36c04c:	469b      	mov	fp, r3
  36c04e:	6020      	str	r0, [r4, #0]
  36c050:	2302      	movs	r3, #2
  36c052:	0080      	lsls	r0, r0, #2
  36c054:	4459      	add	r1, fp
  36c056:	2215      	movs	r2, #21
  36c058:	f715 fa62 	bl	281520 <_Z11CustomAllocjPKcii>
  36c05c:	6823      	ldr	r3, [r4, #0]
  36c05e:	1c07      	adds	r7, r0, #0
  36c060:	6060      	str	r0, [r4, #4]
  36c062:	2b00      	cmp	r3, #0
  36c064:	dd0b      	ble.n	36c07e <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x52>
  36c066:	2600      	movs	r6, #0
  36c068:	e000      	b.n	36c06c <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x40>
  36c06a:	6867      	ldr	r7, [r4, #4]
  36c06c:	1c28      	adds	r0, r5, #0
  36c06e:	f7fd faf9 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c072:	00b3      	lsls	r3, r6, #2
  36c074:	51d8      	str	r0, [r3, r7]
  36c076:	6823      	ldr	r3, [r4, #0]
  36c078:	3601      	adds	r6, #1
  36c07a:	42b3      	cmp	r3, r6
  36c07c:	dcf5      	bgt.n	36c06a <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x3e>
  36c07e:	1c28      	adds	r0, r5, #0
  36c080:	f7fd faf0 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c084:	4649      	mov	r1, r9
  36c086:	60a0      	str	r0, [r4, #8]
  36c088:	2302      	movs	r3, #2
  36c08a:	0080      	lsls	r0, r0, #2
  36c08c:	4459      	add	r1, fp
  36c08e:	221b      	movs	r2, #27
  36c090:	f715 fa46 	bl	281520 <_Z11CustomAllocjPKcii>
  36c094:	68a3      	ldr	r3, [r4, #8]
  36c096:	1c07      	adds	r7, r0, #0
  36c098:	60e0      	str	r0, [r4, #12]
  36c09a:	2b00      	cmp	r3, #0
  36c09c:	dd0b      	ble.n	36c0b6 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x8a>
  36c09e:	2600      	movs	r6, #0
  36c0a0:	e000      	b.n	36c0a4 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x78>
  36c0a2:	68e7      	ldr	r7, [r4, #12]
  36c0a4:	1c28      	adds	r0, r5, #0
  36c0a6:	f7fd fadd 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c0aa:	00b3      	lsls	r3, r6, #2
  36c0ac:	51d8      	str	r0, [r3, r7]
  36c0ae:	68a3      	ldr	r3, [r4, #8]
  36c0b0:	3601      	adds	r6, #1
  36c0b2:	42b3      	cmp	r3, r6
  36c0b4:	dcf5      	bgt.n	36c0a2 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x76>
  36c0b6:	1c28      	adds	r0, r5, #0
  36c0b8:	f7fd fad4 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c0bc:	4649      	mov	r1, r9
  36c0be:	6120      	str	r0, [r4, #16]
  36c0c0:	2302      	movs	r3, #2
  36c0c2:	0080      	lsls	r0, r0, #2
  36c0c4:	4459      	add	r1, fp
  36c0c6:	2221      	movs	r2, #33
  36c0c8:	f715 fa2a 	bl	281520 <_Z11CustomAllocjPKcii>
  36c0cc:	6923      	ldr	r3, [r4, #16]
  36c0ce:	1c07      	adds	r7, r0, #0
  36c0d0:	6160      	str	r0, [r4, #20]
  36c0d2:	2b00      	cmp	r3, #0
  36c0d4:	dd0b      	ble.n	36c0ee <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0xc2>
  36c0d6:	2600      	movs	r6, #0
  36c0d8:	e000      	b.n	36c0dc <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0xb0>
  36c0da:	6967      	ldr	r7, [r4, #20]
  36c0dc:	1c28      	adds	r0, r5, #0
  36c0de:	f7fd fac1 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c0e2:	00b3      	lsls	r3, r6, #2
  36c0e4:	51d8      	str	r0, [r3, r7]
  36c0e6:	6923      	ldr	r3, [r4, #16]
  36c0e8:	3601      	adds	r6, #1
  36c0ea:	42b3      	cmp	r3, r6
  36c0ec:	dcf5      	bgt.n	36c0da <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0xae>
  36c0ee:	1c28      	adds	r0, r5, #0
  36c0f0:	f7fd fab8 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c0f4:	4649      	mov	r1, r9
  36c0f6:	61a0      	str	r0, [r4, #24]
  36c0f8:	2302      	movs	r3, #2
  36c0fa:	0080      	lsls	r0, r0, #2
  36c0fc:	4459      	add	r1, fp
  36c0fe:	2227      	movs	r2, #39
  36c100:	f715 fa0e 	bl	281520 <_Z11CustomAllocjPKcii>
  36c104:	69a3      	ldr	r3, [r4, #24]
  36c106:	1c07      	adds	r7, r0, #0
  36c108:	61e0      	str	r0, [r4, #28]
  36c10a:	2b00      	cmp	r3, #0
  36c10c:	dd0b      	ble.n	36c126 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0xfa>
  36c10e:	2600      	movs	r6, #0
  36c110:	e000      	b.n	36c114 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0xe8>
  36c112:	69e7      	ldr	r7, [r4, #28]
  36c114:	1c28      	adds	r0, r5, #0
  36c116:	f7fd faa5 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c11a:	00b3      	lsls	r3, r6, #2
  36c11c:	51d8      	str	r0, [r3, r7]
  36c11e:	69a3      	ldr	r3, [r4, #24]
  36c120:	3601      	adds	r6, #1
  36c122:	42b3      	cmp	r3, r6
  36c124:	dcf5      	bgt.n	36c112 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0xe6>
  36c126:	1c28      	adds	r0, r5, #0
  36c128:	f7fd fa9c 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c12c:	4649      	mov	r1, r9
  36c12e:	6220      	str	r0, [r4, #32]
  36c130:	2302      	movs	r3, #2
  36c132:	0080      	lsls	r0, r0, #2
  36c134:	4459      	add	r1, fp
  36c136:	222d      	movs	r2, #45
  36c138:	f715 f9f2 	bl	281520 <_Z11CustomAllocjPKcii>
  36c13c:	6a23      	ldr	r3, [r4, #32]
  36c13e:	1c07      	adds	r7, r0, #0
  36c140:	6260      	str	r0, [r4, #36]
  36c142:	2b00      	cmp	r3, #0
  36c144:	dd0b      	ble.n	36c15e <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x132>
  36c146:	2600      	movs	r6, #0
  36c148:	e000      	b.n	36c14c <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x120>
  36c14a:	6a67      	ldr	r7, [r4, #36]
  36c14c:	1c28      	adds	r0, r5, #0
  36c14e:	f7fd fa89 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c152:	00b3      	lsls	r3, r6, #2
  36c154:	51d8      	str	r0, [r3, r7]
  36c156:	6a23      	ldr	r3, [r4, #32]
  36c158:	3601      	adds	r6, #1
  36c15a:	42b3      	cmp	r3, r6
  36c15c:	dcf5      	bgt.n	36c14a <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x11e>
  36c15e:	1c28      	adds	r0, r5, #0
  36c160:	f7fd fa80 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c164:	4649      	mov	r1, r9
  36c166:	62a0      	str	r0, [r4, #40]
  36c168:	2302      	movs	r3, #2
  36c16a:	0080      	lsls	r0, r0, #2
  36c16c:	4459      	add	r1, fp
  36c16e:	2233      	movs	r2, #51
  36c170:	f715 f9d6 	bl	281520 <_Z11CustomAllocjPKcii>
  36c174:	6aa3      	ldr	r3, [r4, #40]
  36c176:	1c07      	adds	r7, r0, #0
  36c178:	62e0      	str	r0, [r4, #44]
  36c17a:	2b00      	cmp	r3, #0
  36c17c:	dd0b      	ble.n	36c196 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x16a>
  36c17e:	2600      	movs	r6, #0
  36c180:	e000      	b.n	36c184 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x158>
  36c182:	6ae7      	ldr	r7, [r4, #44]
  36c184:	1c28      	adds	r0, r5, #0
  36c186:	f7fd fa6d 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c18a:	00b3      	lsls	r3, r6, #2
  36c18c:	51d8      	str	r0, [r3, r7]
  36c18e:	6aa3      	ldr	r3, [r4, #40]
  36c190:	3601      	adds	r6, #1
  36c192:	42b3      	cmp	r3, r6
  36c194:	dcf5      	bgt.n	36c182 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x156>
  36c196:	1c28      	adds	r0, r5, #0
  36c198:	f7fd fa64 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c19c:	4649      	mov	r1, r9
  36c19e:	6320      	str	r0, [r4, #48]
  36c1a0:	2302      	movs	r3, #2
  36c1a2:	0080      	lsls	r0, r0, #2
  36c1a4:	4459      	add	r1, fp
  36c1a6:	2239      	movs	r2, #57
  36c1a8:	f715 f9ba 	bl	281520 <_Z11CustomAllocjPKcii>
  36c1ac:	6b23      	ldr	r3, [r4, #48]
  36c1ae:	1c07      	adds	r7, r0, #0
  36c1b0:	6360      	str	r0, [r4, #52]
  36c1b2:	2b00      	cmp	r3, #0
  36c1b4:	dd0b      	ble.n	36c1ce <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x1a2>
  36c1b6:	2600      	movs	r6, #0
  36c1b8:	e000      	b.n	36c1bc <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x190>
  36c1ba:	6b67      	ldr	r7, [r4, #52]
  36c1bc:	1c28      	adds	r0, r5, #0
  36c1be:	f7fd fa51 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c1c2:	00b3      	lsls	r3, r6, #2
  36c1c4:	51d8      	str	r0, [r3, r7]
  36c1c6:	6b23      	ldr	r3, [r4, #48]
  36c1c8:	3601      	adds	r6, #1
  36c1ca:	42b3      	cmp	r3, r6
  36c1cc:	dcf5      	bgt.n	36c1ba <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x18e>
  36c1ce:	1c28      	adds	r0, r5, #0
  36c1d0:	f7fd fa48 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c1d4:	4649      	mov	r1, r9
  36c1d6:	63a0      	str	r0, [r4, #56]
  36c1d8:	2302      	movs	r3, #2
  36c1da:	0080      	lsls	r0, r0, #2
  36c1dc:	4459      	add	r1, fp
  36c1de:	223f      	movs	r2, #63
  36c1e0:	f715 f99e 	bl	281520 <_Z11CustomAllocjPKcii>
  36c1e4:	6ba3      	ldr	r3, [r4, #56]
  36c1e6:	1c07      	adds	r7, r0, #0
  36c1e8:	63e0      	str	r0, [r4, #60]
  36c1ea:	2b00      	cmp	r3, #0
  36c1ec:	dd0b      	ble.n	36c206 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x1da>
  36c1ee:	2600      	movs	r6, #0
  36c1f0:	e000      	b.n	36c1f4 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x1c8>
  36c1f2:	6be7      	ldr	r7, [r4, #60]
  36c1f4:	1c28      	adds	r0, r5, #0
  36c1f6:	f7fd fa35 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c1fa:	00b3      	lsls	r3, r6, #2
  36c1fc:	51d8      	str	r0, [r3, r7]
  36c1fe:	6ba3      	ldr	r3, [r4, #56]
  36c200:	3601      	adds	r6, #1
  36c202:	42b3      	cmp	r3, r6
  36c204:	dcf5      	bgt.n	36c1f2 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x1c6>
  36c206:	1c28      	adds	r0, r5, #0
  36c208:	f7fd fa2c 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c20c:	4649      	mov	r1, r9
  36c20e:	6420      	str	r0, [r4, #64]
  36c210:	2302      	movs	r3, #2
  36c212:	0080      	lsls	r0, r0, #2
  36c214:	4459      	add	r1, fp
  36c216:	2245      	movs	r2, #69
  36c218:	f715 f982 	bl	281520 <_Z11CustomAllocjPKcii>
  36c21c:	6c23      	ldr	r3, [r4, #64]
  36c21e:	1c07      	adds	r7, r0, #0
  36c220:	6460      	str	r0, [r4, #68]
  36c222:	2b00      	cmp	r3, #0
  36c224:	dd0b      	ble.n	36c23e <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x212>
  36c226:	2600      	movs	r6, #0
  36c228:	e000      	b.n	36c22c <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x200>
  36c22a:	6c67      	ldr	r7, [r4, #68]
  36c22c:	1c28      	adds	r0, r5, #0
  36c22e:	f7fd fa19 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c232:	00b3      	lsls	r3, r6, #2
  36c234:	51d8      	str	r0, [r3, r7]
  36c236:	6c23      	ldr	r3, [r4, #64]
  36c238:	3601      	adds	r6, #1
  36c23a:	42b3      	cmp	r3, r6
  36c23c:	dcf5      	bgt.n	36c22a <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x1fe>
  36c23e:	1c28      	adds	r0, r5, #0
  36c240:	f7fd fa10 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c244:	4649      	mov	r1, r9
  36c246:	64a0      	str	r0, [r4, #72]
  36c248:	2302      	movs	r3, #2
  36c24a:	0080      	lsls	r0, r0, #2
  36c24c:	4459      	add	r1, fp
  36c24e:	224b      	movs	r2, #75
  36c250:	f715 f966 	bl	281520 <_Z11CustomAllocjPKcii>
  36c254:	6ca3      	ldr	r3, [r4, #72]
  36c256:	1c07      	adds	r7, r0, #0
  36c258:	64e0      	str	r0, [r4, #76]
  36c25a:	2b00      	cmp	r3, #0
  36c25c:	dd0b      	ble.n	36c276 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x24a>
  36c25e:	2600      	movs	r6, #0
  36c260:	e000      	b.n	36c264 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x238>
  36c262:	6ce7      	ldr	r7, [r4, #76]
  36c264:	1c28      	adds	r0, r5, #0
  36c266:	f7fd f9fd 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c26a:	00b3      	lsls	r3, r6, #2
  36c26c:	51d8      	str	r0, [r3, r7]
  36c26e:	6ca3      	ldr	r3, [r4, #72]
  36c270:	3601      	adds	r6, #1
  36c272:	42b3      	cmp	r3, r6
  36c274:	dcf5      	bgt.n	36c262 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x236>
  36c276:	1c28      	adds	r0, r5, #0
  36c278:	f7fd f9f4 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c27c:	4649      	mov	r1, r9
  36c27e:	6520      	str	r0, [r4, #80]
  36c280:	2302      	movs	r3, #2
  36c282:	0080      	lsls	r0, r0, #2
  36c284:	4459      	add	r1, fp
  36c286:	2251      	movs	r2, #81
  36c288:	f715 f94a 	bl	281520 <_Z11CustomAllocjPKcii>
  36c28c:	6d23      	ldr	r3, [r4, #80]
  36c28e:	1c07      	adds	r7, r0, #0
  36c290:	6560      	str	r0, [r4, #84]
  36c292:	2b00      	cmp	r3, #0
  36c294:	dd0b      	ble.n	36c2ae <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x282>
  36c296:	2600      	movs	r6, #0
  36c298:	e000      	b.n	36c29c <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x270>
  36c29a:	6d67      	ldr	r7, [r4, #84]
  36c29c:	1c28      	adds	r0, r5, #0
  36c29e:	f7fd f9e1 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c2a2:	00b3      	lsls	r3, r6, #2
  36c2a4:	51d8      	str	r0, [r3, r7]
  36c2a6:	6d23      	ldr	r3, [r4, #80]
  36c2a8:	3601      	adds	r6, #1
  36c2aa:	42b3      	cmp	r3, r6
  36c2ac:	dcf5      	bgt.n	36c29a <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x26e>
  36c2ae:	1c28      	adds	r0, r5, #0
  36c2b0:	f7fd f9d8 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c2b4:	4649      	mov	r1, r9
  36c2b6:	65a0      	str	r0, [r4, #88]
  36c2b8:	2302      	movs	r3, #2
  36c2ba:	0080      	lsls	r0, r0, #2
  36c2bc:	4459      	add	r1, fp
  36c2be:	2257      	movs	r2, #87
  36c2c0:	f715 f92e 	bl	281520 <_Z11CustomAllocjPKcii>
  36c2c4:	6da3      	ldr	r3, [r4, #88]
  36c2c6:	1c07      	adds	r7, r0, #0
  36c2c8:	65e0      	str	r0, [r4, #92]
  36c2ca:	2b00      	cmp	r3, #0
  36c2cc:	dd0b      	ble.n	36c2e6 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x2ba>
  36c2ce:	2600      	movs	r6, #0
  36c2d0:	e000      	b.n	36c2d4 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x2a8>
  36c2d2:	6de7      	ldr	r7, [r4, #92]
  36c2d4:	1c28      	adds	r0, r5, #0
  36c2d6:	f7fd f9c5 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c2da:	00b3      	lsls	r3, r6, #2
  36c2dc:	51d8      	str	r0, [r3, r7]
  36c2de:	6da3      	ldr	r3, [r4, #88]
  36c2e0:	3601      	adds	r6, #1
  36c2e2:	42b3      	cmp	r3, r6
  36c2e4:	dcf5      	bgt.n	36c2d2 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x2a6>
  36c2e6:	1c28      	adds	r0, r5, #0
  36c2e8:	f7fd f9bc 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c2ec:	4649      	mov	r1, r9
  36c2ee:	6620      	str	r0, [r4, #96]
  36c2f0:	2302      	movs	r3, #2
  36c2f2:	0080      	lsls	r0, r0, #2
  36c2f4:	4459      	add	r1, fp
  36c2f6:	225d      	movs	r2, #93
  36c2f8:	f715 f912 	bl	281520 <_Z11CustomAllocjPKcii>
  36c2fc:	6e23      	ldr	r3, [r4, #96]
  36c2fe:	1c07      	adds	r7, r0, #0
  36c300:	6660      	str	r0, [r4, #100]
  36c302:	2b00      	cmp	r3, #0
  36c304:	dd0b      	ble.n	36c31e <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x2f2>
  36c306:	2600      	movs	r6, #0
  36c308:	e000      	b.n	36c30c <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x2e0>
  36c30a:	6e67      	ldr	r7, [r4, #100]
  36c30c:	1c28      	adds	r0, r5, #0
  36c30e:	f7fd f9a9 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c312:	00b3      	lsls	r3, r6, #2
  36c314:	51d8      	str	r0, [r3, r7]
  36c316:	6e23      	ldr	r3, [r4, #96]
  36c318:	3601      	adds	r6, #1
  36c31a:	42b3      	cmp	r3, r6
  36c31c:	dcf5      	bgt.n	36c30a <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x2de>
  36c31e:	1c28      	adds	r0, r5, #0
  36c320:	f7fd f9a0 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c324:	4649      	mov	r1, r9
  36c326:	66a0      	str	r0, [r4, #104]
  36c328:	2302      	movs	r3, #2
  36c32a:	0080      	lsls	r0, r0, #2
  36c32c:	4459      	add	r1, fp
  36c32e:	2263      	movs	r2, #99
  36c330:	f715 f8f6 	bl	281520 <_Z11CustomAllocjPKcii>
  36c334:	6ea3      	ldr	r3, [r4, #104]
  36c336:	1c07      	adds	r7, r0, #0
  36c338:	66e0      	str	r0, [r4, #108]
  36c33a:	2b00      	cmp	r3, #0
  36c33c:	dd0b      	ble.n	36c356 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x32a>
  36c33e:	2600      	movs	r6, #0
  36c340:	e000      	b.n	36c344 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x318>
  36c342:	6ee7      	ldr	r7, [r4, #108]
  36c344:	1c28      	adds	r0, r5, #0
  36c346:	f7fd f98d 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c34a:	00b3      	lsls	r3, r6, #2
  36c34c:	51d8      	str	r0, [r3, r7]
  36c34e:	6ea3      	ldr	r3, [r4, #104]
  36c350:	3601      	adds	r6, #1
  36c352:	42b3      	cmp	r3, r6
  36c354:	dcf5      	bgt.n	36c342 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x316>
  36c356:	1c28      	adds	r0, r5, #0
  36c358:	f7fd fabc 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  36c35c:	6720      	str	r0, [r4, #112]
  36c35e:	1c28      	adds	r0, r5, #0
  36c360:	f7fd f980 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c364:	4649      	mov	r1, r9
  36c366:	6760      	str	r0, [r4, #116]
  36c368:	2302      	movs	r3, #2
  36c36a:	0080      	lsls	r0, r0, #2
  36c36c:	4459      	add	r1, fp
  36c36e:	226a      	movs	r2, #106
  36c370:	f715 f8d6 	bl	281520 <_Z11CustomAllocjPKcii>
  36c374:	6f63      	ldr	r3, [r4, #116]
  36c376:	1c07      	adds	r7, r0, #0
  36c378:	67a0      	str	r0, [r4, #120]
  36c37a:	2b00      	cmp	r3, #0
  36c37c:	dd10      	ble.n	36c3a0 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x374>
  36c37e:	2600      	movs	r6, #0
  36c380:	e005      	b.n	36c38e <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x362>
  36c382:	46c0      	nop			(mov r8, r8)
  36c384:	00307b3c 	.word	0x00307b3c
  36c388:	fff5158c 	.word	0xfff5158c
  36c38c:	6fa7      	ldr	r7, [r4, #120]
  36c38e:	1c28      	adds	r0, r5, #0
  36c390:	f7fd f968 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c394:	00b3      	lsls	r3, r6, #2
  36c396:	51d8      	str	r0, [r3, r7]
  36c398:	6f63      	ldr	r3, [r4, #116]
  36c39a:	3601      	adds	r6, #1
  36c39c:	42b3      	cmp	r3, r6
  36c39e:	dcf5      	bgt.n	36c38c <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x360>
  36c3a0:	1c28      	adds	r0, r5, #0
  36c3a2:	f7fd f95f 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c3a6:	4649      	mov	r1, r9
  36c3a8:	67e0      	str	r0, [r4, #124]
  36c3aa:	2302      	movs	r3, #2
  36c3ac:	0080      	lsls	r0, r0, #2
  36c3ae:	4459      	add	r1, fp
  36c3b0:	2270      	movs	r2, #112
  36c3b2:	f715 f8b5 	bl	281520 <_Z11CustomAllocjPKcii>
  36c3b6:	2380      	movs	r3, #128
  36c3b8:	50e0      	str	r0, [r4, r3]
  36c3ba:	6fe3      	ldr	r3, [r4, #124]
  36c3bc:	1c07      	adds	r7, r0, #0
  36c3be:	2b00      	cmp	r3, #0
  36c3c0:	dd0e      	ble.n	36c3e0 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x3b4>
  36c3c2:	2280      	movs	r2, #128
  36c3c4:	2600      	movs	r6, #0
  36c3c6:	4690      	mov	r8, r2
  36c3c8:	e001      	b.n	36c3ce <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x3a2>
  36c3ca:	4643      	mov	r3, r8
  36c3cc:	58e7      	ldr	r7, [r4, r3]
  36c3ce:	1c28      	adds	r0, r5, #0
  36c3d0:	f7fd f948 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c3d4:	00b3      	lsls	r3, r6, #2
  36c3d6:	51d8      	str	r0, [r3, r7]
  36c3d8:	6fe3      	ldr	r3, [r4, #124]
  36c3da:	3601      	adds	r6, #1
  36c3dc:	42b3      	cmp	r3, r6
  36c3de:	dcf4      	bgt.n	36c3ca <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x39e>
  36c3e0:	1c28      	adds	r0, r5, #0
  36c3e2:	f7fd f93f 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c3e6:	2684      	movs	r6, #132
  36c3e8:	4649      	mov	r1, r9
  36c3ea:	51a0      	str	r0, [r4, r6]
  36c3ec:	2302      	movs	r3, #2
  36c3ee:	0080      	lsls	r0, r0, #2
  36c3f0:	4459      	add	r1, fp
  36c3f2:	2276      	movs	r2, #118
  36c3f4:	f715 f894 	bl	281520 <_Z11CustomAllocjPKcii>
  36c3f8:	2388      	movs	r3, #136
  36c3fa:	50e0      	str	r0, [r4, r3]
  36c3fc:	59a3      	ldr	r3, [r4, r6]
  36c3fe:	1c07      	adds	r7, r0, #0
  36c400:	2b00      	cmp	r3, #0
  36c402:	dd11      	ble.n	36c428 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x3fc>
  36c404:	2384      	movs	r3, #132
  36c406:	2288      	movs	r2, #136
  36c408:	2600      	movs	r6, #0
  36c40a:	4698      	mov	r8, r3
  36c40c:	4692      	mov	sl, r2
  36c40e:	e001      	b.n	36c414 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x3e8>
  36c410:	4653      	mov	r3, sl
  36c412:	58e7      	ldr	r7, [r4, r3]
  36c414:	1c28      	adds	r0, r5, #0
  36c416:	f7fd f925 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c41a:	00b3      	lsls	r3, r6, #2
  36c41c:	51d8      	str	r0, [r3, r7]
  36c41e:	4642      	mov	r2, r8
  36c420:	58a3      	ldr	r3, [r4, r2]
  36c422:	3601      	adds	r6, #1
  36c424:	42b3      	cmp	r3, r6
  36c426:	dcf3      	bgt.n	36c410 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x3e4>
  36c428:	1c28      	adds	r0, r5, #0
  36c42a:	f7fd f91b 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c42e:	268c      	movs	r6, #140
  36c430:	4649      	mov	r1, r9
  36c432:	51a0      	str	r0, [r4, r6]
  36c434:	2302      	movs	r3, #2
  36c436:	0080      	lsls	r0, r0, #2
  36c438:	4459      	add	r1, fp
  36c43a:	227c      	movs	r2, #124
  36c43c:	f715 f870 	bl	281520 <_Z11CustomAllocjPKcii>
  36c440:	2390      	movs	r3, #144
  36c442:	50e0      	str	r0, [r4, r3]
  36c444:	59a3      	ldr	r3, [r4, r6]
  36c446:	1c07      	adds	r7, r0, #0
  36c448:	2b00      	cmp	r3, #0
  36c44a:	dd11      	ble.n	36c470 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x444>
  36c44c:	238c      	movs	r3, #140
  36c44e:	2290      	movs	r2, #144
  36c450:	2600      	movs	r6, #0
  36c452:	4698      	mov	r8, r3
  36c454:	4692      	mov	sl, r2
  36c456:	e001      	b.n	36c45c <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x430>
  36c458:	4653      	mov	r3, sl
  36c45a:	58e7      	ldr	r7, [r4, r3]
  36c45c:	1c28      	adds	r0, r5, #0
  36c45e:	f7fd f901 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c462:	00b3      	lsls	r3, r6, #2
  36c464:	51d8      	str	r0, [r3, r7]
  36c466:	4642      	mov	r2, r8
  36c468:	58a3      	ldr	r3, [r4, r2]
  36c46a:	3601      	adds	r6, #1
  36c46c:	42b3      	cmp	r3, r6
  36c46e:	dcf3      	bgt.n	36c458 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x42c>
  36c470:	1c28      	adds	r0, r5, #0
  36c472:	f7fd f8f7 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c476:	2694      	movs	r6, #148
  36c478:	4649      	mov	r1, r9
  36c47a:	51a0      	str	r0, [r4, r6]
  36c47c:	2302      	movs	r3, #2
  36c47e:	0080      	lsls	r0, r0, #2
  36c480:	4459      	add	r1, fp
  36c482:	2282      	movs	r2, #130
  36c484:	f715 f84c 	bl	281520 <_Z11CustomAllocjPKcii>
  36c488:	2398      	movs	r3, #152
  36c48a:	50e0      	str	r0, [r4, r3]
  36c48c:	59a3      	ldr	r3, [r4, r6]
  36c48e:	1c07      	adds	r7, r0, #0
  36c490:	2b00      	cmp	r3, #0
  36c492:	dd11      	ble.n	36c4b8 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x48c>
  36c494:	2394      	movs	r3, #148
  36c496:	2298      	movs	r2, #152
  36c498:	2600      	movs	r6, #0
  36c49a:	4698      	mov	r8, r3
  36c49c:	4692      	mov	sl, r2
  36c49e:	e001      	b.n	36c4a4 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x478>
  36c4a0:	4653      	mov	r3, sl
  36c4a2:	58e7      	ldr	r7, [r4, r3]
  36c4a4:	1c28      	adds	r0, r5, #0
  36c4a6:	f7fd f8dd 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c4aa:	00b3      	lsls	r3, r6, #2
  36c4ac:	51d8      	str	r0, [r3, r7]
  36c4ae:	4642      	mov	r2, r8
  36c4b0:	58a3      	ldr	r3, [r4, r2]
  36c4b2:	3601      	adds	r6, #1
  36c4b4:	42b3      	cmp	r3, r6
  36c4b6:	dcf3      	bgt.n	36c4a0 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x474>
  36c4b8:	1c28      	adds	r0, r5, #0
  36c4ba:	f7fd f8d3 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c4be:	269c      	movs	r6, #156
  36c4c0:	4649      	mov	r1, r9
  36c4c2:	51a0      	str	r0, [r4, r6]
  36c4c4:	2302      	movs	r3, #2
  36c4c6:	0080      	lsls	r0, r0, #2
  36c4c8:	4459      	add	r1, fp
  36c4ca:	2288      	movs	r2, #136
  36c4cc:	f715 f828 	bl	281520 <_Z11CustomAllocjPKcii>
  36c4d0:	23a0      	movs	r3, #160
  36c4d2:	50e0      	str	r0, [r4, r3]
  36c4d4:	59a3      	ldr	r3, [r4, r6]
  36c4d6:	1c07      	adds	r7, r0, #0
  36c4d8:	2b00      	cmp	r3, #0
  36c4da:	dd11      	ble.n	36c500 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x4d4>
  36c4dc:	239c      	movs	r3, #156
  36c4de:	22a0      	movs	r2, #160
  36c4e0:	2600      	movs	r6, #0
  36c4e2:	4698      	mov	r8, r3
  36c4e4:	4692      	mov	sl, r2
  36c4e6:	e001      	b.n	36c4ec <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x4c0>
  36c4e8:	4653      	mov	r3, sl
  36c4ea:	58e7      	ldr	r7, [r4, r3]
  36c4ec:	1c28      	adds	r0, r5, #0
  36c4ee:	f7fd f8b9 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c4f2:	00b3      	lsls	r3, r6, #2
  36c4f4:	51d8      	str	r0, [r3, r7]
  36c4f6:	4642      	mov	r2, r8
  36c4f8:	58a3      	ldr	r3, [r4, r2]
  36c4fa:	3601      	adds	r6, #1
  36c4fc:	42b3      	cmp	r3, r6
  36c4fe:	dcf3      	bgt.n	36c4e8 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x4bc>
  36c500:	1c28      	adds	r0, r5, #0
  36c502:	f7fd f8af 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c506:	26a4      	movs	r6, #164
  36c508:	4649      	mov	r1, r9
  36c50a:	51a0      	str	r0, [r4, r6]
  36c50c:	2302      	movs	r3, #2
  36c50e:	0080      	lsls	r0, r0, #2
  36c510:	4459      	add	r1, fp
  36c512:	228e      	movs	r2, #142
  36c514:	f715 f804 	bl	281520 <_Z11CustomAllocjPKcii>
  36c518:	23a8      	movs	r3, #168
  36c51a:	50e0      	str	r0, [r4, r3]
  36c51c:	59a3      	ldr	r3, [r4, r6]
  36c51e:	1c07      	adds	r7, r0, #0
  36c520:	2b00      	cmp	r3, #0
  36c522:	dd11      	ble.n	36c548 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x51c>
  36c524:	23a4      	movs	r3, #164
  36c526:	22a8      	movs	r2, #168
  36c528:	2600      	movs	r6, #0
  36c52a:	4698      	mov	r8, r3
  36c52c:	4692      	mov	sl, r2
  36c52e:	e001      	b.n	36c534 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x508>
  36c530:	4653      	mov	r3, sl
  36c532:	58e7      	ldr	r7, [r4, r3]
  36c534:	1c28      	adds	r0, r5, #0
  36c536:	f7fd f895 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c53a:	00b3      	lsls	r3, r6, #2
  36c53c:	51d8      	str	r0, [r3, r7]
  36c53e:	4642      	mov	r2, r8
  36c540:	58a3      	ldr	r3, [r4, r2]
  36c542:	3601      	adds	r6, #1
  36c544:	42b3      	cmp	r3, r6
  36c546:	dcf3      	bgt.n	36c530 <_ZN7Structs16CharacterSoundFX4ReadER10DataStream+0x504>
  36c548:	bc3c      	pop	{r2, r3, r4, r5}
  36c54a:	4690      	mov	r8, r2
  36c54c:	4699      	mov	r9, r3
  36c54e:	46a2      	mov	sl, r4
  36c550:	46ab      	mov	fp, r5
  36c552:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
