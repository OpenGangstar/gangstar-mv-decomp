/* _ZN12SoundManager5pauseEi
 * SoundManager::pause(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64287
 * Address: 0x0036f7d9  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64287
 * Status: analysis listing
 */

0036f7d8 <_ZN12SoundManager5pauseEi>:
  36f7d8:	b510      	push	{r4, lr}
  36f7da:	4b05      	ldr	r3, [pc, #20]	(36f7f0 <_ZN12SoundManager5pauseEi+0x18>)
  36f7dc:	4a05      	ldr	r2, [pc, #20]	(36f7f4 <_ZN12SoundManager5pauseEi+0x1c>)
  36f7de:	447b      	add	r3, pc
  36f7e0:	589b      	ldr	r3, [r3, r2]
  36f7e2:	781b      	ldrb	r3, [r3, #0]
  36f7e4:	2b00      	cmp	r3, #0
  36f7e6:	d002      	beq.n	36f7ee <_ZN12SoundManager5pauseEi+0x16>
  36f7e8:	1c08      	adds	r0, r1, #0
  36f7ea:	f004 fb53 	bl	373e94 <nativePauseSoundBig>
  36f7ee:	bd10      	pop	{r4, pc}
  36f7f0:	003043a6 	.word	0x003043a6
  36f7f4:	00000a90 	.word	0x00000a90
