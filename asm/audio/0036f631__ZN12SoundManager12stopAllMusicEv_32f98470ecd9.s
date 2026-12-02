/* _ZN12SoundManager12stopAllMusicEv
 * SoundManager::stopAllMusic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55778
 * Address: 0x0036f631  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55778
 * Status: analysis listing
 */

0036f630 <_ZN12SoundManager12stopAllMusicEv>:
  36f630:	b510      	push	{r4, lr}
  36f632:	4b05      	ldr	r3, [pc, #20]	(36f648 <_ZN12SoundManager12stopAllMusicEv+0x18>)
  36f634:	4a05      	ldr	r2, [pc, #20]	(36f64c <_ZN12SoundManager12stopAllMusicEv+0x1c>)
  36f636:	447b      	add	r3, pc
  36f638:	589b      	ldr	r3, [r3, r2]
  36f63a:	781b      	ldrb	r3, [r3, #0]
  36f63c:	2b00      	cmp	r3, #0
  36f63e:	d001      	beq.n	36f644 <_ZN12SoundManager12stopAllMusicEv+0x14>
  36f640:	f004 fda6 	bl	374190 <nativeStopAllSounds>
  36f644:	bd10      	pop	{r4, pc}
  36f646:	46c0      	nop			(mov r8, r8)
  36f648:	0030454e 	.word	0x0030454e
  36f64c:	00000a90 	.word	0x00000a90
