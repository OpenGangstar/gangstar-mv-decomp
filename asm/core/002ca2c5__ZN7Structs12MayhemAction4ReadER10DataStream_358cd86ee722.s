/* _ZN7Structs12MayhemAction4ReadER10DataStream
 * Structs::MayhemAction::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53797
 * Address: 0x002ca2c5  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:missions
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53797
 * Status: analysis listing
 */

002ca2c4 <_ZN7Structs12MayhemAction4ReadER10DataStream>:
  2ca2c4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2ca2c6:	1c05      	adds	r5, r0, #0
  2ca2c8:	1c08      	adds	r0, r1, #0
  2ca2ca:	1c0f      	adds	r7, r1, #0
  2ca2cc:	f09f f9ca 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2ca2d0:	4c0d      	ldr	r4, [pc, #52]	(2ca308 <_ZN7Structs12MayhemAction4ReadER10DataStream+0x44>)
  2ca2d2:	490e      	ldr	r1, [pc, #56]	(2ca30c <_ZN7Structs12MayhemAction4ReadER10DataStream+0x48>)
  2ca2d4:	6028      	str	r0, [r5, #0]
  2ca2d6:	447c      	add	r4, pc
  2ca2d8:	2302      	movs	r3, #2
  2ca2da:	0080      	lsls	r0, r0, #2
  2ca2dc:	1861      	adds	r1, r4, r1
  2ca2de:	220b      	movs	r2, #11
  2ca2e0:	f7b7 f91e 	bl	281520 <_Z11CustomAllocjPKcii>
  2ca2e4:	682b      	ldr	r3, [r5, #0]
  2ca2e6:	1c06      	adds	r6, r0, #0
  2ca2e8:	6068      	str	r0, [r5, #4]
  2ca2ea:	2b00      	cmp	r3, #0
  2ca2ec:	dd0b      	ble.n	2ca306 <_ZN7Structs12MayhemAction4ReadER10DataStream+0x42>
  2ca2ee:	2400      	movs	r4, #0
  2ca2f0:	e000      	b.n	2ca2f4 <_ZN7Structs12MayhemAction4ReadER10DataStream+0x30>
  2ca2f2:	686e      	ldr	r6, [r5, #4]
  2ca2f4:	1c38      	adds	r0, r7, #0
  2ca2f6:	f09f f9b5 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2ca2fa:	00a3      	lsls	r3, r4, #2
  2ca2fc:	5198      	str	r0, [r3, r6]
  2ca2fe:	682b      	ldr	r3, [r5, #0]
  2ca300:	3401      	adds	r4, #1
  2ca302:	42a3      	cmp	r3, r4
  2ca304:	dcf5      	bgt.n	2ca2f2 <_ZN7Structs12MayhemAction4ReadER10DataStream+0x2e>
  2ca306:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2ca308:	003a98ae 	.word	0x003a98ae
  2ca30c:	fff46ea0 	.word	0xfff46ea0
