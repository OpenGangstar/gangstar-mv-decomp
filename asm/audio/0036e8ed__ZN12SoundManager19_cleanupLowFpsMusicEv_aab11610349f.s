/* _ZN12SoundManager19_cleanupLowFpsMusicEv
 * SoundManager::_cleanupLowFpsMusic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67173
 * Address: 0x0036e8ed  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67173
 * Status: analysis listing
 */

0036e8ec <_ZN12SoundManager19_cleanupLowFpsMusicEv>:
  36e8ec:	b510      	push	{r4, lr}
  36e8ee:	4b05      	ldr	r3, [pc, #20]	(36e904 <_ZN12SoundManager19_cleanupLowFpsMusicEv+0x18>)
  36e8f0:	4a05      	ldr	r2, [pc, #20]	(36e908 <_ZN12SoundManager19_cleanupLowFpsMusicEv+0x1c>)
  36e8f2:	447b      	add	r3, pc
  36e8f4:	589b      	ldr	r3, [r3, r2]
  36e8f6:	781b      	ldrb	r3, [r3, #0]
  36e8f8:	2b00      	cmp	r3, #0
  36e8fa:	d002      	beq.n	36e902 <_ZN12SoundManager19_cleanupLowFpsMusicEv+0x16>
  36e8fc:	200d      	movs	r0, #13
  36e8fe:	f005 fb31 	bl	373f64 <nativeStopSoundBig>
  36e902:	bd10      	pop	{r4, pc}
  36e904:	00305292 	.word	0x00305292
  36e908:	00000a90 	.word	0x00000a90
