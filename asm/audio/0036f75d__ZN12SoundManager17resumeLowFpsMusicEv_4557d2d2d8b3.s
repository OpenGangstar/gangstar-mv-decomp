/* _ZN12SoundManager17resumeLowFpsMusicEv
 * SoundManager::resumeLowFpsMusic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63139
 * Address: 0x0036f75d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63139
 * Status: analysis listing
 */

0036f75c <_ZN12SoundManager17resumeLowFpsMusicEv>:
  36f75c:	b510      	push	{r4, lr}
  36f75e:	4b05      	ldr	r3, [pc, #20]	(36f774 <_ZN12SoundManager17resumeLowFpsMusicEv+0x18>)
  36f760:	4a05      	ldr	r2, [pc, #20]	(36f778 <_ZN12SoundManager17resumeLowFpsMusicEv+0x1c>)
  36f762:	447b      	add	r3, pc
  36f764:	589b      	ldr	r3, [r3, r2]
  36f766:	781b      	ldrb	r3, [r3, #0]
  36f768:	2b00      	cmp	r3, #0
  36f76a:	d002      	beq.n	36f772 <_ZN12SoundManager17resumeLowFpsMusicEv+0x16>
  36f76c:	200d      	movs	r0, #13
  36f76e:	f004 fbc5 	bl	373efc <nativeResumeSoundBig>
  36f772:	bd10      	pop	{r4, pc}
  36f774:	00304422 	.word	0x00304422
  36f778:	00000a90 	.word	0x00000a90
