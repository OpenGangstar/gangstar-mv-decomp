/* _ZN7Structs4Path4ReadER10DataStream
 * Structs::Path::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49070
 * Address: 0x0029dccd  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:world
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49070
 * Status: analysis listing
 */

0029dccc <_ZN7Structs4Path4ReadER10DataStream>:
  29dccc:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  29dcce:	1c0f      	adds	r7, r1, #0
  29dcd0:	1c05      	adds	r5, r0, #0
  29dcd2:	f7ff ff3f 	bl	29db54 <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  29dcd6:	1c38      	adds	r0, r7, #0
  29dcd8:	f0cb fcc4 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dcdc:	4c0d      	ldr	r4, [pc, #52]	(29dd14 <_ZN7Structs4Path4ReadER10DataStream+0x48>)
  29dcde:	490e      	ldr	r1, [pc, #56]	(29dd18 <_ZN7Structs4Path4ReadER10DataStream+0x4c>)
  29dce0:	6428      	str	r0, [r5, #64]
  29dce2:	447c      	add	r4, pc
  29dce4:	2302      	movs	r3, #2
  29dce6:	0080      	lsls	r0, r0, #2
  29dce8:	1861      	adds	r1, r4, r1
  29dcea:	22d5      	movs	r2, #213
  29dcec:	f7e3 fc18 	bl	281520 <_Z11CustomAllocjPKcii>
  29dcf0:	6c2b      	ldr	r3, [r5, #64]
  29dcf2:	1c06      	adds	r6, r0, #0
  29dcf4:	6468      	str	r0, [r5, #68]
  29dcf6:	2b00      	cmp	r3, #0
  29dcf8:	dd0b      	ble.n	29dd12 <_ZN7Structs4Path4ReadER10DataStream+0x46>
  29dcfa:	2400      	movs	r4, #0
  29dcfc:	e000      	b.n	29dd00 <_ZN7Structs4Path4ReadER10DataStream+0x34>
  29dcfe:	6c6e      	ldr	r6, [r5, #68]
  29dd00:	1c38      	adds	r0, r7, #0
  29dd02:	f0cb fcaf 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dd06:	00a3      	lsls	r3, r4, #2
  29dd08:	5198      	str	r0, [r3, r6]
  29dd0a:	6c2b      	ldr	r3, [r5, #64]
  29dd0c:	3401      	adds	r4, #1
  29dd0e:	42a3      	cmp	r3, r4
  29dd10:	dcf5      	bgt.n	29dcfe <_ZN7Structs4Path4ReadER10DataStream+0x32>
  29dd12:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  29dd14:	003d5ea2 	.word	0x003d5ea2
  29dd18:	fff45644 	.word	0xfff45644
