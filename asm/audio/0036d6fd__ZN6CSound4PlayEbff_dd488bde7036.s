/* _ZN6CSound4PlayEbff
 * CSound::Play(bool, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52895
 * Address: 0x0036d6fd  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CSound
 * Source file candidate: CSound.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52895
 * Status: analysis listing
 */

0036d6fc <_ZN6CSound4PlayEbff>:
  36d6fc:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36d6fe:	4657      	mov	r7, sl
  36d700:	4646      	mov	r6, r8
  36d702:	b4c0      	push	{r6, r7}
  36d704:	469a      	mov	sl, r3
  36d706:	6e03      	ldr	r3, [r0, #96]
  36d708:	1c04      	adds	r4, r0, #0
  36d70a:	1c15      	adds	r5, r2, #0
  36d70c:	2b02      	cmp	r3, #2
  36d70e:	d01e      	beq.n	36d74e <_ZN6CSound4PlayEbff+0x52>
  36d710:	2758      	movs	r7, #88
  36d712:	55c1      	strb	r1, [r0, r7]
  36d714:	65e2      	str	r2, [r4, #92]
  36d716:	f1db fe6b 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36d71a:	2330      	movs	r3, #48
  36d71c:	191b      	adds	r3, r3, r4
  36d71e:	1c2a      	adds	r2, r5, #0
  36d720:	1c19      	adds	r1, r3, #0
  36d722:	4698      	mov	r8, r3
  36d724:	2300      	movs	r3, #0
  36d726:	1c06      	adds	r6, r0, #0
  36d728:	f1db fb96 	bl	548e58 <_ZN3vox9VoxEngine7SetGainERNS_13EmitterHandleEff>
  36d72c:	4909      	ldr	r1, [pc, #36]	(36d754 <_ZN6CSound4PlayEbff+0x58>)
  36d72e:	4650      	mov	r0, sl
  36d730:	f711 ecc0 	blx	27f0b4 <_stack+0x1ff0b4>
  36d734:	5de5      	ldrb	r5, [r4, r7]
  36d736:	1c03      	adds	r3, r0, #0
  36d738:	4641      	mov	r1, r8
  36d73a:	1c30      	adds	r0, r6, #0
  36d73c:	1c2a      	adds	r2, r5, #0
  36d73e:	f1db fb37 	bl	548db0 <_ZN3vox9VoxEngine4PlayERNS_13EmitterHandleEbf>
  36d742:	2300      	movs	r3, #0
  36d744:	6623      	str	r3, [r4, #96]
  36d746:	bc0c      	pop	{r2, r3}
  36d748:	4690      	mov	r8, r2
  36d74a:	469a      	mov	sl, r3
  36d74c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  36d74e:	2303      	movs	r3, #3
  36d750:	6603      	str	r3, [r0, #96]
  36d752:	e7f8      	b.n	36d746 <_ZN6CSound4PlayEbff+0x4a>
  36d754:	447a0000 	.word	0x447a0000
