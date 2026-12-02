/* _ZN12SoundManager15playLowFpsMusicEib
 * SoundManager::playLowFpsMusic(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61143
 * Address: 0x0036e955  Size: 0x90
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61143
 * Status: analysis listing
 */

0036e954 <_ZN12SoundManager15playLowFpsMusicEib>:
  36e954:	b5f0      	push	{r4, r5, r6, r7, lr}
  36e956:	4647      	mov	r7, r8
  36e958:	b480      	push	{r7}
  36e95a:	4c1b      	ldr	r4, [pc, #108]	(36e9c8 <_ZN12SoundManager15playLowFpsMusicEib+0x74>)
  36e95c:	4d1b      	ldr	r5, [pc, #108]	(36e9cc <_ZN12SoundManager15playLowFpsMusicEib+0x78>)
  36e95e:	b09a      	sub	sp, #104
  36e960:	447c      	add	r4, pc
  36e962:	5963      	ldr	r3, [r4, r5]
  36e964:	1c0f      	adds	r7, r1, #0
  36e966:	1c16      	adds	r6, r2, #0
  36e968:	681b      	ldr	r3, [r3, #0]
  36e96a:	9319      	str	r3, [sp, #100]
  36e96c:	4b18      	ldr	r3, [pc, #96]	(36e9d0 <_ZN12SoundManager15playLowFpsMusicEib+0x7c>)
  36e96e:	58e3      	ldr	r3, [r4, r3]
  36e970:	781b      	ldrb	r3, [r3, #0]
  36e972:	2b00      	cmp	r3, #0
  36e974:	d003      	beq.n	36e97e <_ZN12SoundManager15playLowFpsMusicEib+0x2a>
  36e976:	4b17      	ldr	r3, [pc, #92]	(36e9d4 <_ZN12SoundManager15playLowFpsMusicEib+0x80>)
  36e978:	5cc3      	ldrb	r3, [r0, r3]
  36e97a:	2b00      	cmp	r3, #0
  36e97c:	d008      	beq.n	36e990 <_ZN12SoundManager15playLowFpsMusicEib+0x3c>
  36e97e:	5963      	ldr	r3, [r4, r5]
  36e980:	9a19      	ldr	r2, [sp, #100]
  36e982:	681b      	ldr	r3, [r3, #0]
  36e984:	429a      	cmp	r2, r3
  36e986:	d11d      	bne.n	36e9c4 <_ZN12SoundManager15playLowFpsMusicEib+0x70>
  36e988:	b01a      	add	sp, #104
  36e98a:	bc04      	pop	{r2}
  36e98c:	4690      	mov	r8, r2
  36e98e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36e990:	2260      	movs	r2, #96
  36e992:	a801      	add	r0, sp, #4
  36e994:	2100      	movs	r1, #0
  36e996:	9300      	str	r3, [sp, #0]
  36e998:	f70f efde 	blx	27e958 <_stack+0x1fe958>
  36e99c:	4b0e      	ldr	r3, [pc, #56]	(36e9d8 <_ZN12SoundManager15playLowFpsMusicEib+0x84>)
  36e99e:	191b      	adds	r3, r3, r4
  36e9a0:	4698      	mov	r8, r3
  36e9a2:	4b0e      	ldr	r3, [pc, #56]	(36e9dc <_ZN12SoundManager15playLowFpsMusicEib+0x88>)
  36e9a4:	58e3      	ldr	r3, [r4, r3]
  36e9a6:	6818      	ldr	r0, [r3, #0]
  36e9a8:	f710 e998 	blx	27ecdc <_stack+0x1fecdc>
  36e9ac:	1c02      	adds	r2, r0, #0
  36e9ae:	1c0b      	adds	r3, r1, #0
  36e9b0:	4668      	mov	r0, sp
  36e9b2:	4641      	mov	r1, r8
  36e9b4:	f710 ea94 	blx	27eee0 <_stack+0x1feee0>
  36e9b8:	1c38      	adds	r0, r7, #0
  36e9ba:	4909      	ldr	r1, [pc, #36]	(36e9e0 <_ZN12SoundManager15playLowFpsMusicEib+0x8c>)
  36e9bc:	1c32      	adds	r2, r6, #0
  36e9be:	f005 fa09 	bl	373dd4 <nativePlaySoundBig>
  36e9c2:	e7dc      	b.n	36e97e <_ZN12SoundManager15playLowFpsMusicEib+0x2a>
  36e9c4:	f70f ef44 	blx	27e850 <_stack+0x1fe850>
  36e9c8:	00305224 	.word	0x00305224
  36e9cc:	00002ec8 	.word	0x00002ec8
  36e9d0:	00000a90 	.word	0x00000a90
  36e9d4:	0000023d 	.word	0x0000023d
  36e9d8:	fff46fa8 	.word	0xfff46fa8
  36e9dc:	00001288 	.word	0x00001288
  36e9e0:	42aa0000 	.word	0x42aa0000
