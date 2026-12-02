/* _ZN6CSound6ResumeEv
 * CSound::Resume()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61249
 * Address: 0x0036d69d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CSound
 * Source file candidate: CSound.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61249
 * Status: analysis listing
 */

0036d69c <_ZN6CSound6ResumeEv>:
  36d69c:	b510      	push	{r4, lr}
  36d69e:	1c04      	adds	r4, r0, #0
  36d6a0:	f1db fea6 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36d6a4:	1c21      	adds	r1, r4, #0
  36d6a6:	3130      	adds	r1, #48
  36d6a8:	2200      	movs	r2, #0
  36d6aa:	f1db fb51 	bl	548d50 <_ZN3vox9VoxEngine6ResumeERNS_13EmitterHandleEf>
  36d6ae:	2300      	movs	r3, #0
  36d6b0:	6623      	str	r3, [r4, #96]
  36d6b2:	bd10      	pop	{r4, pc}
