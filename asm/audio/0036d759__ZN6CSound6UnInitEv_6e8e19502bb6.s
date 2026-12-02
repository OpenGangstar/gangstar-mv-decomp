/* _ZN6CSound6UnInitEv
 * CSound::UnInit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69819
 * Address: 0x0036d759  Size: 0x90
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CSound
 * Source file candidate: CSound.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69819
 * Status: analysis listing
 */

0036d758 <_ZN6CSound6UnInitEv>:
  36d758:	b5f0      	push	{r4, r5, r6, r7, lr}
  36d75a:	4647      	mov	r7, r8
  36d75c:	b480      	push	{r7}
  36d75e:	4680      	mov	r8, r0
  36d760:	4647      	mov	r7, r8
  36d762:	b094      	sub	sp, #80
  36d764:	3730      	adds	r7, #48
  36d766:	f1db fe43 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36d76a:	1c39      	adds	r1, r7, #0
  36d76c:	2200      	movs	r2, #0
  36d76e:	f1db fb0f 	bl	548d90 <_ZN3vox9VoxEngine4StopERNS_13EmitterHandleEf>
  36d772:	ad0a      	add	r5, sp, #40
  36d774:	2201      	movs	r2, #1
  36d776:	4252      	negs	r2, r2
  36d778:	17d3      	asrs	r3, r2, #31
  36d77a:	4e18      	ldr	r6, [pc, #96]	(36d7dc <_ZN6CSound6UnInitEv+0x84>)
  36d77c:	60aa      	str	r2, [r5, #8]
  36d77e:	60eb      	str	r3, [r5, #12]
  36d780:	4b17      	ldr	r3, [pc, #92]	(36d7e0 <_ZN6CSound6UnInitEv+0x88>)
  36d782:	447e      	add	r6, pc
  36d784:	2400      	movs	r4, #0
  36d786:	58f3      	ldr	r3, [r6, r3]
  36d788:	1c29      	adds	r1, r5, #0
  36d78a:	1c38      	adds	r0, r7, #0
  36d78c:	3308      	adds	r3, #8
  36d78e:	930a      	str	r3, [sp, #40]
  36d790:	612c      	str	r4, [r5, #16]
  36d792:	616c      	str	r4, [r5, #20]
  36d794:	61ac      	str	r4, [r5, #24]
  36d796:	61ec      	str	r4, [r5, #28]
  36d798:	622c      	str	r4, [r5, #32]
  36d79a:	f1de fee7 	bl	54c56c <_ZN3vox13EmitterHandleaSERKS0_>
  36d79e:	1c28      	adds	r0, r5, #0
  36d7a0:	f1de ff0a 	bl	54c5b8 <_ZN3vox13EmitterHandleD1Ev>
  36d7a4:	466d      	mov	r5, sp
  36d7a6:	2201      	movs	r2, #1
  36d7a8:	4252      	negs	r2, r2
  36d7aa:	17d3      	asrs	r3, r2, #31
  36d7ac:	60aa      	str	r2, [r5, #8]
  36d7ae:	60eb      	str	r3, [r5, #12]
  36d7b0:	4b0c      	ldr	r3, [pc, #48]	(36d7e4 <_ZN6CSound6UnInitEv+0x8c>)
  36d7b2:	4640      	mov	r0, r8
  36d7b4:	4669      	mov	r1, sp
  36d7b6:	58f3      	ldr	r3, [r6, r3]
  36d7b8:	3008      	adds	r0, #8
  36d7ba:	9404      	str	r4, [sp, #16]
  36d7bc:	3308      	adds	r3, #8
  36d7be:	9300      	str	r3, [sp, #0]
  36d7c0:	9405      	str	r4, [sp, #20]
  36d7c2:	9406      	str	r4, [sp, #24]
  36d7c4:	9407      	str	r4, [sp, #28]
  36d7c6:	9408      	str	r4, [sp, #32]
  36d7c8:	f1e0 fb26 	bl	54de18 <_ZN3vox10DataHandleaSERKS0_>
  36d7cc:	4668      	mov	r0, sp
  36d7ce:	f1e0 fb49 	bl	54de64 <_ZN3vox10DataHandleD1Ev>
  36d7d2:	b014      	add	sp, #80
  36d7d4:	bc04      	pop	{r2}
  36d7d6:	4690      	mov	r8, r2
  36d7d8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36d7da:	46c0      	nop			(mov r8, r8)
  36d7dc:	00306402 	.word	0x00306402
  36d7e0:	00002180 	.word	0x00002180
  36d7e4:	000012cc 	.word	0x000012cc
