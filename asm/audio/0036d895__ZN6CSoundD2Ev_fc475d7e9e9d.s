/* _ZN6CSoundD2Ev
 * CSound::~CSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65306
 * Address: 0x0036d895  Size: 0xac
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CSound
 * Source file candidate: CSound.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65306
 * Status: analysis listing
 */

0036d894 <_ZN6CSoundD2Ev>:
  36d894:	b5f0      	push	{r4, r5, r6, r7, lr}
  36d896:	4657      	mov	r7, sl
  36d898:	4646      	mov	r6, r8
  36d89a:	b4c0      	push	{r6, r7}
  36d89c:	4e24      	ldr	r6, [pc, #144]	(36d930 <_ZN6CSoundD2Ev+0x9c>)
  36d89e:	4b25      	ldr	r3, [pc, #148]	(36d934 <_ZN6CSoundD2Ev+0xa0>)
  36d8a0:	b095      	sub	sp, #84
  36d8a2:	447e      	add	r6, pc
  36d8a4:	58f3      	ldr	r3, [r6, r3]
  36d8a6:	ad0a      	add	r5, sp, #40
  36d8a8:	1c07      	adds	r7, r0, #0
  36d8aa:	3308      	adds	r3, #8
  36d8ac:	6003      	str	r3, [r0, #0]
  36d8ae:	f1db fd9f 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36d8b2:	2301      	movs	r3, #1
  36d8b4:	425b      	negs	r3, r3
  36d8b6:	17dc      	asrs	r4, r3, #31
  36d8b8:	60ab      	str	r3, [r5, #8]
  36d8ba:	60ec      	str	r4, [r5, #12]
  36d8bc:	4b1e      	ldr	r3, [pc, #120]	(36d938 <_ZN6CSoundD2Ev+0xa4>)
  36d8be:	2230      	movs	r2, #48
  36d8c0:	19d2      	adds	r2, r2, r7
  36d8c2:	58f3      	ldr	r3, [r6, r3]
  36d8c4:	2400      	movs	r4, #0
  36d8c6:	1c29      	adds	r1, r5, #0
  36d8c8:	3308      	adds	r3, #8
  36d8ca:	1c10      	adds	r0, r2, #0
  36d8cc:	4692      	mov	sl, r2
  36d8ce:	930a      	str	r3, [sp, #40]
  36d8d0:	612c      	str	r4, [r5, #16]
  36d8d2:	616c      	str	r4, [r5, #20]
  36d8d4:	61ac      	str	r4, [r5, #24]
  36d8d6:	61ec      	str	r4, [r5, #28]
  36d8d8:	622c      	str	r4, [r5, #32]
  36d8da:	f1de fe47 	bl	54c56c <_ZN3vox13EmitterHandleaSERKS0_>
  36d8de:	1c28      	adds	r0, r5, #0
  36d8e0:	f1de fe6a 	bl	54c5b8 <_ZN3vox13EmitterHandleD1Ev>
  36d8e4:	2208      	movs	r2, #8
  36d8e6:	19d2      	adds	r2, r2, r7
  36d8e8:	4690      	mov	r8, r2
  36d8ea:	466d      	mov	r5, sp
  36d8ec:	2201      	movs	r2, #1
  36d8ee:	4252      	negs	r2, r2
  36d8f0:	17d3      	asrs	r3, r2, #31
  36d8f2:	60aa      	str	r2, [r5, #8]
  36d8f4:	60eb      	str	r3, [r5, #12]
  36d8f6:	4b11      	ldr	r3, [pc, #68]	(36d93c <_ZN6CSoundD2Ev+0xa8>)
  36d8f8:	4669      	mov	r1, sp
  36d8fa:	4640      	mov	r0, r8
  36d8fc:	58f3      	ldr	r3, [r6, r3]
  36d8fe:	9404      	str	r4, [sp, #16]
  36d900:	9405      	str	r4, [sp, #20]
  36d902:	3308      	adds	r3, #8
  36d904:	9300      	str	r3, [sp, #0]
  36d906:	9406      	str	r4, [sp, #24]
  36d908:	9407      	str	r4, [sp, #28]
  36d90a:	9408      	str	r4, [sp, #32]
  36d90c:	f1e0 fa84 	bl	54de18 <_ZN3vox10DataHandleaSERKS0_>
  36d910:	4668      	mov	r0, sp
  36d912:	f1e0 faa7 	bl	54de64 <_ZN3vox10DataHandleD1Ev>
  36d916:	4650      	mov	r0, sl
  36d918:	f1de fe4e 	bl	54c5b8 <_ZN3vox13EmitterHandleD1Ev>
  36d91c:	4640      	mov	r0, r8
  36d91e:	f1e0 faa1 	bl	54de64 <_ZN3vox10DataHandleD1Ev>
  36d922:	b015      	add	sp, #84
  36d924:	1c38      	adds	r0, r7, #0
  36d926:	bc0c      	pop	{r2, r3}
  36d928:	4690      	mov	r8, r2
  36d92a:	469a      	mov	sl, r3
  36d92c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36d92e:	46c0      	nop			(mov r8, r8)
  36d930:	003062e2 	.word	0x003062e2
  36d934:	00000e6c 	.word	0x00000e6c
  36d938:	00002180 	.word	0x00002180
  36d93c:	000012cc 	.word	0x000012cc
