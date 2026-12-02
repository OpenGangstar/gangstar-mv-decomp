/* _ZN7Vehicle26RegisterCarSoundsCallbacksEv
 * Vehicle::RegisterCarSoundsCallbacks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60414
 * Address: 0x0034bfe5  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60414
 * Status: analysis listing
 */

0034bfe4 <_ZN7Vehicle26RegisterCarSoundsCallbacksEv>:
  34bfe4:	b530      	push	{r4, r5, lr}
  34bfe6:	b087      	sub	sp, #28
  34bfe8:	ad01      	add	r5, sp, #4
  34bfea:	1c28      	adds	r0, r5, #0
  34bfec:	4c12      	ldr	r4, [pc, #72]	(34c038 <_ZN7Vehicle26RegisterCarSoundsCallbacksEv+0x54>)
  34bfee:	f01e f929 	bl	36a244 <_ZN17CarSoundCallbacksC1Ev>
  34bff2:	f738 ffd3 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34bff6:	4b11      	ldr	r3, [pc, #68]	(34c03c <_ZN7Vehicle26RegisterCarSoundsCallbacksEv+0x58>)
  34bff8:	447c      	add	r4, pc
  34bffa:	58e3      	ldr	r3, [r4, r3]
  34bffc:	9301      	str	r3, [sp, #4]
  34bffe:	f738 ffcd 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34c002:	4b0f      	ldr	r3, [pc, #60]	(34c040 <_ZN7Vehicle26RegisterCarSoundsCallbacksEv+0x5c>)
  34c004:	58e3      	ldr	r3, [r4, r3]
  34c006:	606b      	str	r3, [r5, #4]
  34c008:	f738 ffc8 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34c00c:	4b0d      	ldr	r3, [pc, #52]	(34c044 <_ZN7Vehicle26RegisterCarSoundsCallbacksEv+0x60>)
  34c00e:	58e3      	ldr	r3, [r4, r3]
  34c010:	60ab      	str	r3, [r5, #8]
  34c012:	f738 ffc3 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34c016:	4b0c      	ldr	r3, [pc, #48]	(34c048 <_ZN7Vehicle26RegisterCarSoundsCallbacksEv+0x64>)
  34c018:	58e3      	ldr	r3, [r4, r3]
  34c01a:	60eb      	str	r3, [r5, #12]
  34c01c:	f738 ffbe 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34c020:	4b0a      	ldr	r3, [pc, #40]	(34c04c <_ZN7Vehicle26RegisterCarSoundsCallbacksEv+0x68>)
  34c022:	1c28      	adds	r0, r5, #0
  34c024:	58e3      	ldr	r3, [r4, r3]
  34c026:	612b      	str	r3, [r5, #16]
  34c028:	f01e f9ca 	bl	36a3c0 <_ZN9CarSounds17RegisterCallbacksERK17CarSoundCallbacks>
  34c02c:	1c28      	adds	r0, r5, #0
  34c02e:	f01e f929 	bl	36a284 <_ZN17CarSoundCallbacksD1Ev>
  34c032:	b007      	add	sp, #28
  34c034:	bd30      	pop	{r4, r5, pc}
  34c036:	46c0      	nop			(mov r8, r8)
  34c038:	00327b8c 	.word	0x00327b8c
  34c03c:	000010a4 	.word	0x000010a4
  34c040:	0000085c 	.word	0x0000085c
  34c044:	0000216c 	.word	0x0000216c
  34c048:	000019c8 	.word	0x000019c8
  34c04c:	00000d7c 	.word	0x00000d7c
