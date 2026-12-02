/* _ZN6CSound5PauseEv
 * CSound::Pause()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52410
 * Address: 0x0036d6b5  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CSound
 * Source file candidate: CSound.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52410
 * Status: analysis listing
 */

0036d6b4 <_ZN6CSound5PauseEv>:
  36d6b4:	b510      	push	{r4, lr}
  36d6b6:	1c04      	adds	r4, r0, #0
  36d6b8:	f1db fe9a 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36d6bc:	1c21      	adds	r1, r4, #0
  36d6be:	3130      	adds	r1, #48
  36d6c0:	2200      	movs	r2, #0
  36d6c2:	f1db fb55 	bl	548d70 <_ZN3vox9VoxEngine5PauseERNS_13EmitterHandleEf>
  36d6c6:	2301      	movs	r3, #1
  36d6c8:	6623      	str	r3, [r4, #96]
  36d6ca:	bd10      	pop	{r4, pc}
