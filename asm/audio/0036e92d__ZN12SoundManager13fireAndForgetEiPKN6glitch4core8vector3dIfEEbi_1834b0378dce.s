/* _ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi
 * SoundManager::fireAndForget(int, glitch::core::vector3d<float> const*, bool, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65182
 * Address: 0x0036e92d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65182
 * Status: analysis listing
 */

0036e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>:
  36e92c:	b510      	push	{r4, lr}
  36e92e:	4b06      	ldr	r3, [pc, #24]	(36e948 <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi+0x1c>)
  36e930:	4a06      	ldr	r2, [pc, #24]	(36e94c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi+0x20>)
  36e932:	447b      	add	r3, pc
  36e934:	589b      	ldr	r3, [r3, r2]
  36e936:	781b      	ldrb	r3, [r3, #0]
  36e938:	2b00      	cmp	r3, #0
  36e93a:	d004      	beq.n	36e946 <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi+0x1a>
  36e93c:	1c08      	adds	r0, r1, #0
  36e93e:	2200      	movs	r2, #0
  36e940:	4903      	ldr	r1, [pc, #12]	(36e950 <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi+0x24>)
  36e942:	f005 fa47 	bl	373dd4 <nativePlaySoundBig>
  36e946:	bd10      	pop	{r4, pc}
  36e948:	00305252 	.word	0x00305252
  36e94c:	00000a90 	.word	0x00000a90
  36e950:	42480000 	.word	0x42480000
