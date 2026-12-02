/* _ZN12SoundManager16pauseLowFpsMusicEv
 * SoundManager::pauseLowFpsMusic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67459
 * Address: 0x0036f7f9  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67459
 * Status: analysis listing
 */

0036f7f8 <_ZN12SoundManager16pauseLowFpsMusicEv>:
  36f7f8:	b510      	push	{r4, lr}
  36f7fa:	4b05      	ldr	r3, [pc, #20]	(36f810 <_ZN12SoundManager16pauseLowFpsMusicEv+0x18>)
  36f7fc:	4a05      	ldr	r2, [pc, #20]	(36f814 <_ZN12SoundManager16pauseLowFpsMusicEv+0x1c>)
  36f7fe:	447b      	add	r3, pc
  36f800:	589b      	ldr	r3, [r3, r2]
  36f802:	781b      	ldrb	r3, [r3, #0]
  36f804:	2b00      	cmp	r3, #0
  36f806:	d002      	beq.n	36f80e <_ZN12SoundManager16pauseLowFpsMusicEv+0x16>
  36f808:	200d      	movs	r0, #13
  36f80a:	f004 fb43 	bl	373e94 <nativePauseSoundBig>
  36f80e:	bd10      	pop	{r4, pc}
  36f810:	00304386 	.word	0x00304386
  36f814:	00000a90 	.word	0x00000a90
