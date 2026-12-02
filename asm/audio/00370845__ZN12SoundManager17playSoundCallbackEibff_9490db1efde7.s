/* _ZN12SoundManager17playSoundCallbackEibff
 * SoundManager::playSoundCallback(int, bool, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47657
 * Address: 0x00370845  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47657
 * Status: analysis listing
 */

00370844 <_ZN12SoundManager17playSoundCallbackEibff>:
  370844:	b5f0      	push	{r4, r5, r6, r7, lr}
  370846:	4657      	mov	r7, sl
  370848:	4646      	mov	r6, r8
  37084a:	b4c0      	push	{r6, r7}
  37084c:	4c18      	ldr	r4, [pc, #96]	(3708b0 <_ZN12SoundManager17playSoundCallbackEibff+0x6c>)
  37084e:	1c1d      	adds	r5, r3, #0
  370850:	4b18      	ldr	r3, [pc, #96]	(3708b4 <_ZN12SoundManager17playSoundCallbackEibff+0x70>)
  370852:	46a4      	mov	ip, r4
  370854:	44fc      	add	ip, pc
  370856:	1c16      	adds	r6, r2, #0
  370858:	4662      	mov	r2, ip
  37085a:	58d3      	ldr	r3, [r2, r3]
  37085c:	b087      	sub	sp, #28
  37085e:	1c04      	adds	r4, r0, #0
  370860:	781b      	ldrb	r3, [r3, #0]
  370862:	1c0f      	adds	r7, r1, #0
  370864:	2b00      	cmp	r3, #0
  370866:	d106      	bne.n	370876 <_ZN12SoundManager17playSoundCallbackEibff+0x32>
  370868:	2001      	movs	r0, #1
  37086a:	4240      	negs	r0, r0
  37086c:	b007      	add	sp, #28
  37086e:	bc0c      	pop	{r2, r3}
  370870:	4690      	mov	r8, r2
  370872:	469a      	mov	sl, r3
  370874:	bdf0      	pop	{r4, r5, r6, r7, pc}
  370876:	f714 fb91 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  37087a:	4682      	mov	sl, r0
  37087c:	f714 fb8e 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  370880:	f7fd fe08 	bl	36e494 <_ZNK12SoundManager12getSfxVolumeEv>
  370884:	490c      	ldr	r1, [pc, #48]	(3708b8 <_ZN12SoundManager17playSoundCallbackEibff+0x74>)
  370886:	4680      	mov	r8, r0
  370888:	1c30      	adds	r0, r6, #0
  37088a:	f70e ec80 	blx	27f18c <_stack+0x1ff18c>
  37088e:	4641      	mov	r1, r8
  370890:	f70e ec7c 	blx	27f18c <_stack+0x1ff18c>
  370894:	2300      	movs	r3, #0
  370896:	2201      	movs	r2, #1
  370898:	9000      	str	r0, [sp, #0]
  37089a:	9301      	str	r3, [sp, #4]
  37089c:	9202      	str	r2, [sp, #8]
  37089e:	9304      	str	r3, [sp, #16]
  3708a0:	4650      	mov	r0, sl
  3708a2:	1c21      	adds	r1, r4, #0
  3708a4:	2200      	movs	r2, #0
  3708a6:	1c3b      	adds	r3, r7, #0
  3708a8:	9503      	str	r5, [sp, #12]
  3708aa:	f7ff fe55 	bl	370558 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE>
  3708ae:	e7dd      	b.n	37086c <_ZN12SoundManager17playSoundCallbackEibff+0x28>
  3708b0:	00303330 	.word	0x00303330
  3708b4:	00000a90 	.word	0x00000a90
  3708b8:	3c23d70a 	.word	0x3c23d70a
