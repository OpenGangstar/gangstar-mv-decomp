/* _ZN9CarSounds5CleanEv
 * CarSounds::Clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57735
 * Address: 0x0036b339  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57735
 * Status: analysis listing
 */

0036b338 <_ZN9CarSounds5CleanEv>:
  36b338:	b510      	push	{r4, lr}
  36b33a:	4b05      	ldr	r3, [pc, #20]	(36b350 <_ZN9CarSounds5CleanEv+0x18>)
  36b33c:	4a05      	ldr	r2, [pc, #20]	(36b354 <_ZN9CarSounds5CleanEv+0x1c>)
  36b33e:	447b      	add	r3, pc
  36b340:	589b      	ldr	r3, [r3, r2]
  36b342:	2200      	movs	r2, #0
  36b344:	701a      	strb	r2, [r3, #0]
  36b346:	f7ff ffe5 	bl	36b314 <_ZN9SoundFade5CleanEv>
  36b34a:	f7ff f847 	bl	36a3dc <_ZN9CarSounds19UnregisterCallbacksEv>
  36b34e:	bd10      	pop	{r4, pc}
  36b350:	00308846 	.word	0x00308846
  36b354:	00002914 	.word	0x00002914
