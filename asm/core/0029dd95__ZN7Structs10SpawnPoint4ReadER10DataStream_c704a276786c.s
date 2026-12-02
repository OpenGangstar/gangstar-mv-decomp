/* _ZN7Structs10SpawnPoint4ReadER10DataStream
 * Structs::SpawnPoint::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65532
 * Address: 0x0029dd95  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:world
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65532
 * Status: analysis listing
 */

0029dd94 <_ZN7Structs10SpawnPoint4ReadER10DataStream>:
  29dd94:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  29dd96:	1c0f      	adds	r7, r1, #0
  29dd98:	1c05      	adds	r5, r0, #0
  29dd9a:	f7ff fedb 	bl	29db54 <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  29dd9e:	1c38      	adds	r0, r7, #0
  29dda0:	f0cb fc60 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29dda4:	6428      	str	r0, [r5, #64]
  29dda6:	1c38      	adds	r0, r7, #0
  29dda8:	f0cb fc5c 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29ddac:	4c12      	ldr	r4, [pc, #72]	(29ddf8 <_ZN7Structs10SpawnPoint4ReadER10DataStream+0x64>)
  29ddae:	4913      	ldr	r1, [pc, #76]	(29ddfc <_ZN7Structs10SpawnPoint4ReadER10DataStream+0x68>)
  29ddb0:	229b      	movs	r2, #155
  29ddb2:	447c      	add	r4, pc
  29ddb4:	6468      	str	r0, [r5, #68]
  29ddb6:	2302      	movs	r3, #2
  29ddb8:	0080      	lsls	r0, r0, #2
  29ddba:	1861      	adds	r1, r4, r1
  29ddbc:	0052      	lsls	r2, r2, #1
  29ddbe:	f7e3 fbaf 	bl	281520 <_Z11CustomAllocjPKcii>
  29ddc2:	6c6b      	ldr	r3, [r5, #68]
  29ddc4:	1c06      	adds	r6, r0, #0
  29ddc6:	64a8      	str	r0, [r5, #72]
  29ddc8:	2b00      	cmp	r3, #0
  29ddca:	dd0b      	ble.n	29dde4 <_ZN7Structs10SpawnPoint4ReadER10DataStream+0x50>
  29ddcc:	2400      	movs	r4, #0
  29ddce:	e000      	b.n	29ddd2 <_ZN7Structs10SpawnPoint4ReadER10DataStream+0x3e>
  29ddd0:	6cae      	ldr	r6, [r5, #72]
  29ddd2:	1c38      	adds	r0, r7, #0
  29ddd4:	f0cb fc46 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29ddd8:	00a3      	lsls	r3, r4, #2
  29ddda:	5198      	str	r0, [r3, r6]
  29dddc:	6c6b      	ldr	r3, [r5, #68]
  29ddde:	3401      	adds	r4, #1
  29dde0:	42a3      	cmp	r3, r4
  29dde2:	dcf5      	bgt.n	29ddd0 <_ZN7Structs10SpawnPoint4ReadER10DataStream+0x3c>
  29dde4:	1c38      	adds	r0, r7, #0
  29dde6:	f0cb fc3d 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29ddea:	64e8      	str	r0, [r5, #76]
  29ddec:	1c38      	adds	r0, r7, #0
  29ddee:	f0cb fc39 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29ddf2:	6528      	str	r0, [r5, #80]
  29ddf4:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  29ddf6:	46c0      	nop			(mov r8, r8)
  29ddf8:	003d5dd2 	.word	0x003d5dd2
  29ddfc:	fff45644 	.word	0xfff45644
