/* _ZN9CarSounds17RegisterCallbacksERK17CarSoundCallbacks
 * CarSounds::RegisterCallbacks(CarSoundCallbacks const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58706
 * Address: 0x0036a3c1  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58706
 * Status: analysis listing
 */

0036a3c0 <_ZN9CarSounds17RegisterCallbacksERK17CarSoundCallbacks>:
  36a3c0:	b510      	push	{r4, lr}
  36a3c2:	4b04      	ldr	r3, [pc, #16]	(36a3d4 <_ZN9CarSounds17RegisterCallbacksERK17CarSoundCallbacks+0x14>)
  36a3c4:	4a04      	ldr	r2, [pc, #16]	(36a3d8 <_ZN9CarSounds17RegisterCallbacksERK17CarSoundCallbacks+0x18>)
  36a3c6:	1c01      	adds	r1, r0, #0
  36a3c8:	447b      	add	r3, pc
  36a3ca:	5898      	ldr	r0, [r3, r2]
  36a3cc:	f7ff ff5c 	bl	36a288 <_ZN17CarSoundCallbacksaSERKS_>
  36a3d0:	bd10      	pop	{r4, pc}
  36a3d2:	46c0      	nop			(mov r8, r8)
  36a3d4:	003097bc 	.word	0x003097bc
  36a3d8:	00002e68 	.word	0x00002e68
