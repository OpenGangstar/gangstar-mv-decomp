/* _ZN6CSound9SetVolumeEf
 * CSound::SetVolume(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51739
 * Address: 0x0036d5c5  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CSound
 * Source file candidate: CSound.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51739
 * Status: analysis listing
 */

0036d5c4 <_ZN6CSound9SetVolumeEf>:
  36d5c4:	b510      	push	{r4, lr}
  36d5c6:	1c04      	adds	r4, r0, #0
  36d5c8:	65c1      	str	r1, [r0, #92]
  36d5ca:	f1db ff11 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36d5ce:	1c21      	adds	r1, r4, #0
  36d5d0:	3130      	adds	r1, #48
  36d5d2:	6de2      	ldr	r2, [r4, #92]
  36d5d4:	2300      	movs	r3, #0
  36d5d6:	f1db fc3f 	bl	548e58 <_ZN3vox9VoxEngine7SetGainERNS_13EmitterHandleEff>
  36d5da:	bd10      	pop	{r4, pc}
