/* _ZN12SoundManager12setSourcePosEiiRKN6glitch4core8vector3dIfEE
 * SoundManager::setSourcePos(int, int, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46372
 * Address: 0x0036e525  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46372
 * Status: analysis listing
 */

0036e524 <_ZN12SoundManager12setSourcePosEiiRKN6glitch4core8vector3dIfEE>:
  36e524:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36e526:	4f0f      	ldr	r7, [pc, #60]	(36e564 <_ZN12SoundManager12setSourcePosEiiRKN6glitch4core8vector3dIfEE+0x40>)
  36e528:	1c1e      	adds	r6, r3, #0
  36e52a:	4b0f      	ldr	r3, [pc, #60]	(36e568 <_ZN12SoundManager12setSourcePosEiiRKN6glitch4core8vector3dIfEE+0x44>)
  36e52c:	447f      	add	r7, pc
  36e52e:	1c04      	adds	r4, r0, #0
  36e530:	58fb      	ldr	r3, [r7, r3]
  36e532:	1c15      	adds	r5, r2, #0
  36e534:	781b      	ldrb	r3, [r3, #0]
  36e536:	2b00      	cmp	r3, #0
  36e538:	d004      	beq.n	36e544 <_ZN12SoundManager12setSourcePosEiiRKN6glitch4core8vector3dIfEE+0x20>
  36e53a:	238c      	movs	r3, #140
  36e53c:	009b      	lsls	r3, r3, #2
  36e53e:	58c3      	ldr	r3, [r0, r3]
  36e540:	079a      	lsls	r2, r3, #30
  36e542:	d400      	bmi.n	36e546 <_ZN12SoundManager12setSourcePosEiiRKN6glitch4core8vector3dIfEE+0x22>
  36e544:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  36e546:	f7ff ff07 	bl	36e358 <_ZN12SoundManager11_getSoundIdEi>
  36e54a:	69e3      	ldr	r3, [r4, #28]
  36e54c:	00ad      	lsls	r5, r5, #2
  36e54e:	0100      	lsls	r0, r0, #4
  36e550:	195d      	adds	r5, r3, r5
  36e552:	5828      	ldr	r0, [r5, r0]
  36e554:	2800      	cmp	r0, #0
  36e556:	d0f5      	beq.n	36e544 <_ZN12SoundManager12setSourcePosEiiRKN6glitch4core8vector3dIfEE+0x20>
  36e558:	6803      	ldr	r3, [r0, #0]
  36e55a:	1c31      	adds	r1, r6, #0
  36e55c:	699b      	ldr	r3, [r3, #24]
  36e55e:	4798      	blx	r3
  36e560:	e7f0      	b.n	36e544 <_ZN12SoundManager12setSourcePosEiiRKN6glitch4core8vector3dIfEE+0x20>
  36e562:	46c0      	nop			(mov r8, r8)
  36e564:	00305658 	.word	0x00305658
  36e568:	00000a90 	.word	0x00000a90
