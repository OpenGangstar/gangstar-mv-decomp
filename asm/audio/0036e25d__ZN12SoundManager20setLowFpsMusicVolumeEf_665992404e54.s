/* _ZN12SoundManager20setLowFpsMusicVolumeEf
 * SoundManager::setLowFpsMusicVolume(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47825
 * Address: 0x0036e25d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47825
 * Status: analysis listing
 */

0036e25c <_ZN12SoundManager20setLowFpsMusicVolumeEf>:
  36e25c:	b510      	push	{r4, lr}
  36e25e:	4b09      	ldr	r3, [pc, #36]	(36e284 <_ZN12SoundManager20setLowFpsMusicVolumeEf+0x28>)
  36e260:	4a09      	ldr	r2, [pc, #36]	(36e288 <_ZN12SoundManager20setLowFpsMusicVolumeEf+0x2c>)
  36e262:	447b      	add	r3, pc
  36e264:	589b      	ldr	r3, [r3, r2]
  36e266:	781b      	ldrb	r3, [r3, #0]
  36e268:	2b00      	cmp	r3, #0
  36e26a:	d00a      	beq.n	36e282 <_ZN12SoundManager20setLowFpsMusicVolumeEf+0x26>
  36e26c:	238c      	movs	r3, #140
  36e26e:	009b      	lsls	r3, r3, #2
  36e270:	58c3      	ldr	r3, [r0, r3]
  36e272:	079a      	lsls	r2, r3, #30
  36e274:	d505      	bpl.n	36e282 <_ZN12SoundManager20setLowFpsMusicVolumeEf+0x26>
  36e276:	6a00      	ldr	r0, [r0, #32]
  36e278:	2800      	cmp	r0, #0
  36e27a:	d002      	beq.n	36e282 <_ZN12SoundManager20setLowFpsMusicVolumeEf+0x26>
  36e27c:	6803      	ldr	r3, [r0, #0]
  36e27e:	6a1b      	ldr	r3, [r3, #32]
  36e280:	4798      	blx	r3
  36e282:	bd10      	pop	{r4, pc}
  36e284:	00305922 	.word	0x00305922
  36e288:	00000a90 	.word	0x00000a90
