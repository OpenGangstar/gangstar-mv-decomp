/* _ZN12SoundManager9setVolumeEiif
 * SoundManager::setVolume(int, int, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50693
 * Address: 0x0036e429  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50693
 * Status: analysis listing
 */

0036e428 <_ZN12SoundManager9setVolumeEiif>:
  36e428:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36e42a:	4f0f      	ldr	r7, [pc, #60]	(36e468 <_ZN12SoundManager9setVolumeEiif+0x40>)
  36e42c:	1c1e      	adds	r6, r3, #0
  36e42e:	4b0f      	ldr	r3, [pc, #60]	(36e46c <_ZN12SoundManager9setVolumeEiif+0x44>)
  36e430:	447f      	add	r7, pc
  36e432:	1c04      	adds	r4, r0, #0
  36e434:	58fb      	ldr	r3, [r7, r3]
  36e436:	1c15      	adds	r5, r2, #0
  36e438:	781b      	ldrb	r3, [r3, #0]
  36e43a:	2b00      	cmp	r3, #0
  36e43c:	d004      	beq.n	36e448 <_ZN12SoundManager9setVolumeEiif+0x20>
  36e43e:	238c      	movs	r3, #140
  36e440:	009b      	lsls	r3, r3, #2
  36e442:	58c3      	ldr	r3, [r0, r3]
  36e444:	079a      	lsls	r2, r3, #30
  36e446:	d400      	bmi.n	36e44a <_ZN12SoundManager9setVolumeEiif+0x22>
  36e448:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  36e44a:	f7ff ff85 	bl	36e358 <_ZN12SoundManager11_getSoundIdEi>
  36e44e:	69e3      	ldr	r3, [r4, #28]
  36e450:	00ad      	lsls	r5, r5, #2
  36e452:	0100      	lsls	r0, r0, #4
  36e454:	195d      	adds	r5, r3, r5
  36e456:	5828      	ldr	r0, [r5, r0]
  36e458:	2800      	cmp	r0, #0
  36e45a:	d0f5      	beq.n	36e448 <_ZN12SoundManager9setVolumeEiif+0x20>
  36e45c:	6803      	ldr	r3, [r0, #0]
  36e45e:	1c31      	adds	r1, r6, #0
  36e460:	6a1b      	ldr	r3, [r3, #32]
  36e462:	4798      	blx	r3
  36e464:	e7f0      	b.n	36e448 <_ZN12SoundManager9setVolumeEiif+0x20>
  36e466:	46c0      	nop			(mov r8, r8)
  36e468:	00305754 	.word	0x00305754
  36e46c:	00000a90 	.word	0x00000a90
