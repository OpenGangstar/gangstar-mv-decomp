/* _ZN9SoundFade9StartFadeEi
 * SoundFade::StartFade(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67140
 * Address: 0x0036a2c5  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundFade
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67140
 * Status: analysis listing
 */

0036a2c4 <_ZN9SoundFade9StartFadeEi>:
  36a2c4:	b510      	push	{r4, lr}
  36a2c6:	4b10      	ldr	r3, [pc, #64]	(36a308 <_ZN9SoundFade9StartFadeEi+0x44>)
  36a2c8:	6842      	ldr	r2, [r0, #4]
  36a2ca:	447b      	add	r3, pc
  36a2cc:	2a00      	cmp	r2, #0
  36a2ce:	d104      	bne.n	36a2da <_ZN9SoundFade9StartFadeEi+0x16>
  36a2d0:	6081      	str	r1, [r0, #8]
  36a2d2:	2901      	cmp	r1, #1
  36a2d4:	d00e      	beq.n	36a2f4 <_ZN9SoundFade9StartFadeEi+0x30>
  36a2d6:	2902      	cmp	r1, #2
  36a2d8:	d000      	beq.n	36a2dc <_ZN9SoundFade9StartFadeEi+0x18>
  36a2da:	bd10      	pop	{r4, pc}
  36a2dc:	4a0b      	ldr	r2, [pc, #44]	(36a30c <_ZN9SoundFade9StartFadeEi+0x48>)
  36a2de:	4c0c      	ldr	r4, [pc, #48]	(36a310 <_ZN9SoundFade9StartFadeEi+0x4c>)
  36a2e0:	589a      	ldr	r2, [r3, r2]
  36a2e2:	591b      	ldr	r3, [r3, r4]
  36a2e4:	6811      	ldr	r1, [r2, #0]
  36a2e6:	681b      	ldr	r3, [r3, #0]
  36a2e8:	0089      	lsls	r1, r1, #2
  36a2ea:	58cb      	ldr	r3, [r1, r3]
  36a2ec:	6003      	str	r3, [r0, #0]
  36a2ee:	6813      	ldr	r3, [r2, #0]
  36a2f0:	6043      	str	r3, [r0, #4]
  36a2f2:	e7f2      	b.n	36a2da <_ZN9SoundFade9StartFadeEi+0x16>
  36a2f4:	4a06      	ldr	r2, [pc, #24]	(36a310 <_ZN9SoundFade9StartFadeEi+0x4c>)
  36a2f6:	589a      	ldr	r2, [r3, r2]
  36a2f8:	6812      	ldr	r2, [r2, #0]
  36a2fa:	6852      	ldr	r2, [r2, #4]
  36a2fc:	6002      	str	r2, [r0, #0]
  36a2fe:	4a03      	ldr	r2, [pc, #12]	(36a30c <_ZN9SoundFade9StartFadeEi+0x48>)
  36a300:	589b      	ldr	r3, [r3, r2]
  36a302:	681b      	ldr	r3, [r3, #0]
  36a304:	6043      	str	r3, [r0, #4]
  36a306:	e7e8      	b.n	36a2da <_ZN9SoundFade9StartFadeEi+0x16>
  36a308:	003098ba 	.word	0x003098ba
  36a30c:	00000b14 	.word	0x00000b14
  36a310:	00001fbc 	.word	0x00001fbc
