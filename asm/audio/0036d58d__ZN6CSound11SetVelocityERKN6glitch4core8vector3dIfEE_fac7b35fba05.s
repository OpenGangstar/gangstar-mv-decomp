/* _ZN6CSound11SetVelocityERKN6glitch4core8vector3dIfEE
 * CSound::SetVelocity(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57481
 * Address: 0x0036d58d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CSound
 * Source file candidate: CSound.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57481
 * Status: analysis listing
 */

0036d58c <_ZN6CSound11SetVelocityERKN6glitch4core8vector3dIfEE>:
  36d58c:	b530      	push	{r4, r5, lr}
  36d58e:	1c0c      	adds	r4, r1, #0
  36d590:	b083      	sub	sp, #12
  36d592:	1c05      	adds	r5, r0, #0
  36d594:	f1db ff2c 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36d598:	6822      	ldr	r2, [r4, #0]
  36d59a:	6863      	ldr	r3, [r4, #4]
  36d59c:	68a4      	ldr	r4, [r4, #8]
  36d59e:	1c29      	adds	r1, r5, #0
  36d5a0:	3130      	adds	r1, #48
  36d5a2:	9400      	str	r4, [sp, #0]
  36d5a4:	f1db fa86 	bl	548ab4 <_ZN3vox9VoxEngine20Set3DEmitterVelocityERNS_13EmitterHandleEfff>
  36d5a8:	b003      	add	sp, #12
  36d5aa:	bd30      	pop	{r4, r5, pc}
