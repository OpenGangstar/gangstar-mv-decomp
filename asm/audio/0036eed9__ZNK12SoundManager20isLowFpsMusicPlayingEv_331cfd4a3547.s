/* _ZNK12SoundManager20isLowFpsMusicPlayingEv
 * SoundManager::isLowFpsMusicPlaying() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68416
 * Address: 0x0036eed9  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68416
 * Status: analysis listing
 */

0036eed8 <_ZNK12SoundManager20isLowFpsMusicPlayingEv>:
  36eed8:	b510      	push	{r4, lr}
  36eeda:	4b06      	ldr	r3, [pc, #24]	(36eef4 <_ZNK12SoundManager20isLowFpsMusicPlayingEv+0x1c>)
  36eedc:	4a06      	ldr	r2, [pc, #24]	(36eef8 <_ZNK12SoundManager20isLowFpsMusicPlayingEv+0x20>)
  36eede:	2000      	movs	r0, #0
  36eee0:	447b      	add	r3, pc
  36eee2:	589b      	ldr	r3, [r3, r2]
  36eee4:	781b      	ldrb	r3, [r3, #0]
  36eee6:	2b00      	cmp	r3, #0
  36eee8:	d100      	bne.n	36eeec <_ZNK12SoundManager20isLowFpsMusicPlayingEv+0x14>
  36eeea:	bd10      	pop	{r4, pc}
  36eeec:	200d      	movs	r0, #13
  36eeee:	f005 fa13 	bl	374318 <nativeIsMediaPlaying>
  36eef2:	e7fa      	b.n	36eeea <_ZNK12SoundManager20isLowFpsMusicPlayingEv+0x12>
  36eef4:	00304ca4 	.word	0x00304ca4
  36eef8:	00000a90 	.word	0x00000a90
