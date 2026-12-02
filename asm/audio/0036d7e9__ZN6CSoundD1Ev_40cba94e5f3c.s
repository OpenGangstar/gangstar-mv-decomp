/* _ZN6CSoundD1Ev
 * CSound::~CSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57398
 * Address: 0x0036d7e9  Size: 0xac
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CSound
 * Source file candidate: CSound.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57398
 * Status: analysis listing
 */

0036d7e8 <_ZN6CSoundD1Ev>:
  36d7e8:	b5f0      	push	{r4, r5, r6, r7, lr}
  36d7ea:	4657      	mov	r7, sl
  36d7ec:	4646      	mov	r6, r8
  36d7ee:	b4c0      	push	{r6, r7}
  36d7f0:	4e24      	ldr	r6, [pc, #144]	(36d884 <_ZN6CSoundD1Ev+0x9c>)
  36d7f2:	4b25      	ldr	r3, [pc, #148]	(36d888 <_ZN6CSoundD1Ev+0xa0>)
  36d7f4:	b095      	sub	sp, #84
  36d7f6:	447e      	add	r6, pc
  36d7f8:	58f3      	ldr	r3, [r6, r3]
  36d7fa:	ad0a      	add	r5, sp, #40
  36d7fc:	1c07      	adds	r7, r0, #0
  36d7fe:	3308      	adds	r3, #8
  36d800:	6003      	str	r3, [r0, #0]
  36d802:	f1db fdf5 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36d806:	2301      	movs	r3, #1
  36d808:	425b      	negs	r3, r3
  36d80a:	17dc      	asrs	r4, r3, #31
  36d80c:	60ab      	str	r3, [r5, #8]
  36d80e:	60ec      	str	r4, [r5, #12]
  36d810:	4b1e      	ldr	r3, [pc, #120]	(36d88c <_ZN6CSoundD1Ev+0xa4>)
  36d812:	2230      	movs	r2, #48
  36d814:	19d2      	adds	r2, r2, r7
  36d816:	58f3      	ldr	r3, [r6, r3]
  36d818:	2400      	movs	r4, #0
  36d81a:	1c29      	adds	r1, r5, #0
  36d81c:	3308      	adds	r3, #8
  36d81e:	1c10      	adds	r0, r2, #0
  36d820:	4692      	mov	sl, r2
  36d822:	930a      	str	r3, [sp, #40]
  36d824:	612c      	str	r4, [r5, #16]
  36d826:	616c      	str	r4, [r5, #20]
  36d828:	61ac      	str	r4, [r5, #24]
  36d82a:	61ec      	str	r4, [r5, #28]
  36d82c:	622c      	str	r4, [r5, #32]
  36d82e:	f1de fe9d 	bl	54c56c <_ZN3vox13EmitterHandleaSERKS0_>
  36d832:	1c28      	adds	r0, r5, #0
  36d834:	f1de fec0 	bl	54c5b8 <_ZN3vox13EmitterHandleD1Ev>
  36d838:	2208      	movs	r2, #8
  36d83a:	19d2      	adds	r2, r2, r7
  36d83c:	4690      	mov	r8, r2
  36d83e:	466d      	mov	r5, sp
  36d840:	2201      	movs	r2, #1
  36d842:	4252      	negs	r2, r2
  36d844:	17d3      	asrs	r3, r2, #31
  36d846:	60aa      	str	r2, [r5, #8]
  36d848:	60eb      	str	r3, [r5, #12]
  36d84a:	4b11      	ldr	r3, [pc, #68]	(36d890 <_ZN6CSoundD1Ev+0xa8>)
  36d84c:	4669      	mov	r1, sp
  36d84e:	4640      	mov	r0, r8
  36d850:	58f3      	ldr	r3, [r6, r3]
  36d852:	9404      	str	r4, [sp, #16]
  36d854:	9405      	str	r4, [sp, #20]
  36d856:	3308      	adds	r3, #8
  36d858:	9300      	str	r3, [sp, #0]
  36d85a:	9406      	str	r4, [sp, #24]
  36d85c:	9407      	str	r4, [sp, #28]
  36d85e:	9408      	str	r4, [sp, #32]
  36d860:	f1e0 fada 	bl	54de18 <_ZN3vox10DataHandleaSERKS0_>
  36d864:	4668      	mov	r0, sp
  36d866:	f1e0 fafd 	bl	54de64 <_ZN3vox10DataHandleD1Ev>
  36d86a:	4650      	mov	r0, sl
  36d86c:	f1de fea4 	bl	54c5b8 <_ZN3vox13EmitterHandleD1Ev>
  36d870:	4640      	mov	r0, r8
  36d872:	f1e0 faf7 	bl	54de64 <_ZN3vox10DataHandleD1Ev>
  36d876:	b015      	add	sp, #84
  36d878:	1c38      	adds	r0, r7, #0
  36d87a:	bc0c      	pop	{r2, r3}
  36d87c:	4690      	mov	r8, r2
  36d87e:	469a      	mov	sl, r3
  36d880:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36d882:	46c0      	nop			(mov r8, r8)
  36d884:	0030638e 	.word	0x0030638e
  36d888:	00000e6c 	.word	0x00000e6c
  36d88c:	00002180 	.word	0x00002180
  36d890:	000012cc 	.word	0x000012cc
