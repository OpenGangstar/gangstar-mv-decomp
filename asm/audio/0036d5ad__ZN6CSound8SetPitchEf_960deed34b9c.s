/* _ZN6CSound8SetPitchEf
 * CSound::SetPitch(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56706
 * Address: 0x0036d5ad  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CSound
 * Source file candidate: CSound.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56706
 * Status: analysis listing
 */

0036d5ac <_ZN6CSound8SetPitchEf>:
  36d5ac:	b570      	push	{r4, r5, r6, lr}
  36d5ae:	1c05      	adds	r5, r0, #0
  36d5b0:	1c0c      	adds	r4, r1, #0
  36d5b2:	f1db ff1d 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36d5b6:	1c29      	adds	r1, r5, #0
  36d5b8:	3130      	adds	r1, #48
  36d5ba:	1c22      	adds	r2, r4, #0
  36d5bc:	2300      	movs	r3, #0
  36d5be:	f1db fc19 	bl	548df4 <_ZN3vox9VoxEngine8SetPitchERNS_13EmitterHandleEff>
  36d5c2:	bd70      	pop	{r4, r5, r6, pc}
