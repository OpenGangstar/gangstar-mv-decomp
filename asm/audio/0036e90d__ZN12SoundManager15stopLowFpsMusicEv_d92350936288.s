/* _ZN12SoundManager15stopLowFpsMusicEv
 * SoundManager::stopLowFpsMusic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71271
 * Address: 0x0036e90d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71271
 * Status: analysis listing
 */

0036e90c <_ZN12SoundManager15stopLowFpsMusicEv>:
  36e90c:	b510      	push	{r4, lr}
  36e90e:	4b05      	ldr	r3, [pc, #20]	(36e924 <_ZN12SoundManager15stopLowFpsMusicEv+0x18>)
  36e910:	4a05      	ldr	r2, [pc, #20]	(36e928 <_ZN12SoundManager15stopLowFpsMusicEv+0x1c>)
  36e912:	447b      	add	r3, pc
  36e914:	589b      	ldr	r3, [r3, r2]
  36e916:	781b      	ldrb	r3, [r3, #0]
  36e918:	2b00      	cmp	r3, #0
  36e91a:	d002      	beq.n	36e922 <_ZN12SoundManager15stopLowFpsMusicEv+0x16>
  36e91c:	200d      	movs	r0, #13
  36e91e:	f005 fb21 	bl	373f64 <nativeStopSoundBig>
  36e922:	bd10      	pop	{r4, pc}
  36e924:	00305272 	.word	0x00305272
  36e928:	00000a90 	.word	0x00000a90
