/* _ZN6CSound9GetStatusEv
 * CSound::GetStatus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50220
 * Address: 0x0036d5dd  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CSound
 * Source file candidate: CSound.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50220
 * Status: analysis listing
 */

0036d5dc <_ZN6CSound9GetStatusEv>:
  36d5dc:	b510      	push	{r4, lr}
  36d5de:	1c04      	adds	r4, r0, #0
  36d5e0:	f1db ff06 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36d5e4:	1c21      	adds	r1, r4, #0
  36d5e6:	3130      	adds	r1, #48
  36d5e8:	f1db fac2 	bl	548b70 <_ZN3vox9VoxEngine6IsDoneERNS_13EmitterHandleE>
  36d5ec:	2800      	cmp	r0, #0
  36d5ee:	d006      	beq.n	36d5fe <_ZN6CSound9GetStatusEv+0x22>
  36d5f0:	2304      	movs	r3, #4
  36d5f2:	6623      	str	r3, [r4, #96]
  36d5f4:	6fa3      	ldr	r3, [r4, #120]
  36d5f6:	2004      	movs	r0, #4
  36d5f8:	2b00      	cmp	r3, #0
  36d5fa:	d001      	beq.n	36d600 <_ZN6CSound9GetStatusEv+0x24>
  36d5fc:	4798      	blx	r3
  36d5fe:	6e20      	ldr	r0, [r4, #96]
  36d600:	bd10      	pop	{r4, pc}
