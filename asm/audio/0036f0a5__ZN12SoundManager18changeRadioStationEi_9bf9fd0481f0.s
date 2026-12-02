/* _ZN12SoundManager18changeRadioStationEi
 * SoundManager::changeRadioStation(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51111
 * Address: 0x0036f0a5  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51111
 * Status: analysis listing
 */

0036f0a4 <_ZN12SoundManager18changeRadioStationEi>:
  36f0a4:	b570      	push	{r4, r5, r6, lr}
  36f0a6:	4b11      	ldr	r3, [pc, #68]	(36f0ec <_ZN12SoundManager18changeRadioStationEi+0x48>)
  36f0a8:	4a11      	ldr	r2, [pc, #68]	(36f0f0 <_ZN12SoundManager18changeRadioStationEi+0x4c>)
  36f0aa:	1c04      	adds	r4, r0, #0
  36f0ac:	447b      	add	r3, pc
  36f0ae:	589b      	ldr	r3, [r3, r2]
  36f0b0:	1c0d      	adds	r5, r1, #0
  36f0b2:	781b      	ldrb	r3, [r3, #0]
  36f0b4:	2b00      	cmp	r3, #0
  36f0b6:	d004      	beq.n	36f0c2 <_ZN12SoundManager18changeRadioStationEi+0x1e>
  36f0b8:	238c      	movs	r3, #140
  36f0ba:	009b      	lsls	r3, r3, #2
  36f0bc:	58c3      	ldr	r3, [r0, r3]
  36f0be:	07da      	lsls	r2, r3, #31
  36f0c0:	d400      	bmi.n	36f0c4 <_ZN12SoundManager18changeRadioStationEi+0x20>
  36f0c2:	bd70      	pop	{r4, r5, r6, pc}
  36f0c4:	268a      	movs	r6, #138
  36f0c6:	00b6      	lsls	r6, r6, #2
  36f0c8:	5980      	ldr	r0, [r0, r6]
  36f0ca:	f004 ff4b 	bl	373f64 <nativeStopSoundBig>
  36f0ce:	2095      	movs	r0, #149
  36f0d0:	0040      	lsls	r0, r0, #1
  36f0d2:	51a0      	str	r0, [r4, r6]
  36f0d4:	4907      	ldr	r1, [pc, #28]	(36f0f4 <_ZN12SoundManager18changeRadioStationEi+0x50>)
  36f0d6:	2200      	movs	r2, #0
  36f0d8:	f004 fe7c 	bl	373dd4 <nativePlaySoundBig>
  36f0dc:	238b      	movs	r3, #139
  36f0de:	009b      	lsls	r3, r3, #2
  36f0e0:	50e5      	str	r5, [r4, r3]
  36f0e2:	1c20      	adds	r0, r4, #0
  36f0e4:	1c29      	adds	r1, r5, #0
  36f0e6:	f7ff ff81 	bl	36efec <_ZN12SoundManager9playRadioEi>
  36f0ea:	e7ea      	b.n	36f0c2 <_ZN12SoundManager18changeRadioStationEi+0x1e>
  36f0ec:	00304ad8 	.word	0x00304ad8
  36f0f0:	00000a90 	.word	0x00000a90
  36f0f4:	42aa0000 	.word	0x42aa0000
