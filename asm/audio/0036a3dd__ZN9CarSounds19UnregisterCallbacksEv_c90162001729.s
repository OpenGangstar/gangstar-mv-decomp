/* _ZN9CarSounds19UnregisterCallbacksEv
 * CarSounds::UnregisterCallbacks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67627
 * Address: 0x0036a3dd  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67627
 * Status: analysis listing
 */

0036a3dc <_ZN9CarSounds19UnregisterCallbacksEv>:
  36a3dc:	b530      	push	{r4, r5, lr}
  36a3de:	b087      	sub	sp, #28
  36a3e0:	ad01      	add	r5, sp, #4
  36a3e2:	1c28      	adds	r0, r5, #0
  36a3e4:	4c06      	ldr	r4, [pc, #24]	(36a400 <_ZN9CarSounds19UnregisterCallbacksEv+0x24>)
  36a3e6:	f7ff ff2d 	bl	36a244 <_ZN17CarSoundCallbacksC1Ev>
  36a3ea:	4b06      	ldr	r3, [pc, #24]	(36a404 <_ZN9CarSounds19UnregisterCallbacksEv+0x28>)
  36a3ec:	447c      	add	r4, pc
  36a3ee:	1c29      	adds	r1, r5, #0
  36a3f0:	58e0      	ldr	r0, [r4, r3]
  36a3f2:	f7ff ff49 	bl	36a288 <_ZN17CarSoundCallbacksaSERKS_>
  36a3f6:	1c28      	adds	r0, r5, #0
  36a3f8:	f7ff ff44 	bl	36a284 <_ZN17CarSoundCallbacksD1Ev>
  36a3fc:	b007      	add	sp, #28
  36a3fe:	bd30      	pop	{r4, r5, pc}
  36a400:	00309798 	.word	0x00309798
  36a404:	00002e68 	.word	0x00002e68
