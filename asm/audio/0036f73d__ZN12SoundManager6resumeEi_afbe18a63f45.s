/* _ZN12SoundManager6resumeEi
 * SoundManager::resume(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49340
 * Address: 0x0036f73d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49340
 * Status: analysis listing
 */

0036f73c <_ZN12SoundManager6resumeEi>:
  36f73c:	b510      	push	{r4, lr}
  36f73e:	4b05      	ldr	r3, [pc, #20]	(36f754 <_ZN12SoundManager6resumeEi+0x18>)
  36f740:	4a05      	ldr	r2, [pc, #20]	(36f758 <_ZN12SoundManager6resumeEi+0x1c>)
  36f742:	447b      	add	r3, pc
  36f744:	589b      	ldr	r3, [r3, r2]
  36f746:	781b      	ldrb	r3, [r3, #0]
  36f748:	2b00      	cmp	r3, #0
  36f74a:	d002      	beq.n	36f752 <_ZN12SoundManager6resumeEi+0x16>
  36f74c:	1c08      	adds	r0, r1, #0
  36f74e:	f004 fbd5 	bl	373efc <nativeResumeSoundBig>
  36f752:	bd10      	pop	{r4, pc}
  36f754:	00304442 	.word	0x00304442
  36f758:	00000a90 	.word	0x00000a90
