/* _Z16soundEndCallbackv
 * soundEndCallback()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61850
 * Address: 0x003700b9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:soundEndCallback
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61850
 * Status: analysis listing
 */

003700b8 <_Z16soundEndCallbackv>:
  3700b8:	b510      	push	{r4, lr}
  3700ba:	4b06      	ldr	r3, [pc, #24]	(3700d4 <_Z16soundEndCallbackv+0x1c>)
  3700bc:	4a06      	ldr	r2, [pc, #24]	(3700d8 <_Z16soundEndCallbackv+0x20>)
  3700be:	447b      	add	r3, pc
  3700c0:	589b      	ldr	r3, [r3, r2]
  3700c2:	681b      	ldr	r3, [r3, #0]
  3700c4:	2b00      	cmp	r3, #0
  3700c6:	dd03      	ble.n	3700d0 <_Z16soundEndCallbackv+0x18>
  3700c8:	f714 ff68 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  3700cc:	f7fe fb68 	bl	36e7a0 <_ZN12SoundManager11endCutsceneEv>
  3700d0:	bd10      	pop	{r4, pc}
  3700d2:	46c0      	nop			(mov r8, r8)
  3700d4:	00303ac6 	.word	0x00303ac6
  3700d8:	00002f78 	.word	0x00002f78
