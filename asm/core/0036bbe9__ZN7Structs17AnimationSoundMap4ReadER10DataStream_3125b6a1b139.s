/* _ZN7Structs17AnimationSoundMap4ReadER10DataStream
 * Structs::AnimationSoundMap::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47826
 * Address: 0x0036bbe9  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:audio
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47826
 * Status: analysis listing
 */

0036bbe8 <_ZN7Structs17AnimationSoundMap4ReadER10DataStream>:
  36bbe8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36bbea:	1c05      	adds	r5, r0, #0
  36bbec:	1c08      	adds	r0, r1, #0
  36bbee:	1c0f      	adds	r7, r1, #0
  36bbf0:	f7fd fd38 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bbf4:	4c0f      	ldr	r4, [pc, #60]	(36bc34 <_ZN7Structs17AnimationSoundMap4ReadER10DataStream+0x4c>)
  36bbf6:	4910      	ldr	r1, [pc, #64]	(36bc38 <_ZN7Structs17AnimationSoundMap4ReadER10DataStream+0x50>)
  36bbf8:	6028      	str	r0, [r5, #0]
  36bbfa:	447c      	add	r4, pc
  36bbfc:	2302      	movs	r3, #2
  36bbfe:	0080      	lsls	r0, r0, #2
  36bc00:	1861      	adds	r1, r4, r1
  36bc02:	220b      	movs	r2, #11
  36bc04:	f715 fc8c 	bl	281520 <_Z11CustomAllocjPKcii>
  36bc08:	682b      	ldr	r3, [r5, #0]
  36bc0a:	1c06      	adds	r6, r0, #0
  36bc0c:	6068      	str	r0, [r5, #4]
  36bc0e:	2b00      	cmp	r3, #0
  36bc10:	dd0b      	ble.n	36bc2a <_ZN7Structs17AnimationSoundMap4ReadER10DataStream+0x42>
  36bc12:	2400      	movs	r4, #0
  36bc14:	e000      	b.n	36bc18 <_ZN7Structs17AnimationSoundMap4ReadER10DataStream+0x30>
  36bc16:	686e      	ldr	r6, [r5, #4]
  36bc18:	1c38      	adds	r0, r7, #0
  36bc1a:	f7fd fd23 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bc1e:	00a3      	lsls	r3, r4, #2
  36bc20:	5198      	str	r0, [r3, r6]
  36bc22:	682b      	ldr	r3, [r5, #0]
  36bc24:	3401      	adds	r4, #1
  36bc26:	42a3      	cmp	r3, r4
  36bc28:	dcf5      	bgt.n	36bc16 <_ZN7Structs17AnimationSoundMap4ReadER10DataStream+0x2e>
  36bc2a:	1c38      	adds	r0, r7, #0
  36bc2c:	f7fd fd1a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bc30:	60a8      	str	r0, [r5, #8]
  36bc32:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  36bc34:	00307f8a 	.word	0x00307f8a
  36bc38:	fff5158c 	.word	0xfff5158c
