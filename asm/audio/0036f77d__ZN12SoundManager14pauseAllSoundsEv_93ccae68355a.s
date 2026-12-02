/* _ZN12SoundManager14pauseAllSoundsEv
 * SoundManager::pauseAllSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72145
 * Address: 0x0036f77d  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72145
 * Status: analysis listing
 */

0036f77c <_ZN12SoundManager14pauseAllSoundsEv>:
  36f77c:	b510      	push	{r4, lr}
  36f77e:	4b14      	ldr	r3, [pc, #80]	(36f7d0 <_ZN12SoundManager14pauseAllSoundsEv+0x54>)
  36f780:	4a14      	ldr	r2, [pc, #80]	(36f7d4 <_ZN12SoundManager14pauseAllSoundsEv+0x58>)
  36f782:	1c04      	adds	r4, r0, #0
  36f784:	447b      	add	r3, pc
  36f786:	589b      	ldr	r3, [r3, r2]
  36f788:	781b      	ldrb	r3, [r3, #0]
  36f78a:	2b00      	cmp	r3, #0
  36f78c:	d01e      	beq.n	36f7cc <_ZN12SoundManager14pauseAllSoundsEv+0x50>
  36f78e:	238a      	movs	r3, #138
  36f790:	009b      	lsls	r3, r3, #2
  36f792:	58c1      	ldr	r1, [r0, r3]
  36f794:	2900      	cmp	r1, #0
  36f796:	dd04      	ble.n	36f7a2 <_ZN12SoundManager14pauseAllSoundsEv+0x26>
  36f798:	2201      	movs	r2, #1
  36f79a:	4252      	negs	r2, r2
  36f79c:	2300      	movs	r3, #0
  36f79e:	f7ff ff57 	bl	36f650 <_ZN12SoundManager4stopEiif>
  36f7a2:	238f      	movs	r3, #143
  36f7a4:	009b      	lsls	r3, r3, #2
  36f7a6:	2201      	movs	r2, #1
  36f7a8:	54e2      	strb	r2, [r4, r3]
  36f7aa:	f004 fd07 	bl	3741bc <nativePauseAllSounds>
  36f7ae:	68a3      	ldr	r3, [r4, #8]
  36f7b0:	68e2      	ldr	r2, [r4, #12]
  36f7b2:	4293      	cmp	r3, r2
  36f7b4:	d00a      	beq.n	36f7cc <_ZN12SoundManager14pauseAllSoundsEv+0x50>
  36f7b6:	681b      	ldr	r3, [r3, #0]
  36f7b8:	2200      	movs	r2, #0
  36f7ba:	1c20      	adds	r0, r4, #0
  36f7bc:	6819      	ldr	r1, [r3, #0]
  36f7be:	2300      	movs	r3, #0
  36f7c0:	f7ff ff46 	bl	36f650 <_ZN12SoundManager4stopEiif>
  36f7c4:	68a3      	ldr	r3, [r4, #8]
  36f7c6:	68e2      	ldr	r2, [r4, #12]
  36f7c8:	4293      	cmp	r3, r2
  36f7ca:	d1f4      	bne.n	36f7b6 <_ZN12SoundManager14pauseAllSoundsEv+0x3a>
  36f7cc:	bd10      	pop	{r4, pc}
  36f7ce:	46c0      	nop			(mov r8, r8)
  36f7d0:	00304400 	.word	0x00304400
  36f7d4:	00000a90 	.word	0x00000a90
