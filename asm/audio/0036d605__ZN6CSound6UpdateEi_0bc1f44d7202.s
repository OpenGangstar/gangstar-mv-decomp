/* _ZN6CSound6UpdateEi
 * CSound::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68151
 * Address: 0x0036d605  Size: 0x62
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CSound
 * Source file candidate: CSound.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68151
 * Status: analysis listing
 */

0036d604 <_ZN6CSound6UpdateEi>:
  36d604:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36d606:	1c04      	adds	r4, r0, #0
  36d608:	f1db fef2 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36d60c:	1c25      	adds	r5, r4, #0
  36d60e:	3530      	adds	r5, #48
  36d610:	1c29      	adds	r1, r5, #0
  36d612:	1c06      	adds	r6, r0, #0
  36d614:	f1db faac 	bl	548b70 <_ZN3vox9VoxEngine6IsDoneERNS_13EmitterHandleE>
  36d618:	1c29      	adds	r1, r5, #0
  36d61a:	1c07      	adds	r7, r0, #0
  36d61c:	1c30      	adds	r0, r6, #0
  36d61e:	f1db fa95 	bl	548b4c <_ZN3vox9VoxEngine9GetStatusERNS_13EmitterHandleE>
  36d622:	1e3a      	subs	r2, r7, #0
  36d624:	d102      	bne.n	36d62c <_ZN6CSound6UpdateEi+0x28>
  36d626:	1f02      	subs	r2, r0, #4
  36d628:	4250      	negs	r0, r2
  36d62a:	4142      	adcs	r2, r0
  36d62c:	6e25      	ldr	r5, [r4, #96]
  36d62e:	1eab      	subs	r3, r5, #2
  36d630:	2b01      	cmp	r3, #1
  36d632:	d900      	bls.n	36d636 <_ZN6CSound6UpdateEi+0x32>
  36d634:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  36d636:	2a00      	cmp	r2, #0
  36d638:	d0fc      	beq.n	36d634 <_ZN6CSound6UpdateEi+0x30>
  36d63a:	6e63      	ldr	r3, [r4, #100]
  36d63c:	3b01      	subs	r3, #1
  36d63e:	6663      	str	r3, [r4, #100]
  36d640:	2b00      	cmp	r3, #0
  36d642:	dcf7      	bgt.n	36d634 <_ZN6CSound6UpdateEi+0x30>
  36d644:	2304      	movs	r3, #4
  36d646:	6623      	str	r3, [r4, #96]
  36d648:	6fa3      	ldr	r3, [r4, #120]
  36d64a:	2b00      	cmp	r3, #0
  36d64c:	d000      	beq.n	36d650 <_ZN6CSound6UpdateEi+0x4c>
  36d64e:	4798      	blx	r3
  36d650:	2d03      	cmp	r5, #3
  36d652:	d1ef      	bne.n	36d634 <_ZN6CSound6UpdateEi+0x30>
  36d654:	6823      	ldr	r3, [r4, #0]
  36d656:	2258      	movs	r2, #88
  36d658:	5ca1      	ldrb	r1, [r4, r2]
  36d65a:	689d      	ldr	r5, [r3, #8]
  36d65c:	6de2      	ldr	r2, [r4, #92]
  36d65e:	1c20      	adds	r0, r4, #0
  36d660:	2300      	movs	r3, #0
  36d662:	47a8      	blx	r5
  36d664:	e7e6      	b.n	36d634 <_ZN6CSound6UpdateEi+0x30>
