/* _ZN6CSound11SetPositionERKN6glitch4core8vector3dIfEE
 * CSound::SetPosition(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54861
 * Address: 0x0036d669  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CSound
 * Source file candidate: CSound.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54861
 * Status: analysis listing
 */

0036d668 <_ZN6CSound11SetPositionERKN6glitch4core8vector3dIfEE>:
  36d668:	b570      	push	{r4, r5, r6, lr}
  36d66a:	b086      	sub	sp, #24
  36d66c:	ac03      	add	r4, sp, #12
  36d66e:	1c05      	adds	r5, r0, #0
  36d670:	1c20      	adds	r0, r4, #0
  36d672:	f000 fe69 	bl	36e348 <_ZN12SoundManager24convertVisual3DToSound3DERKN6glitch4core8vector3dIfEE>
  36d676:	f1db febb 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36d67a:	3530      	adds	r5, #48
  36d67c:	1c29      	adds	r1, r5, #0
  36d67e:	2200      	movs	r2, #0
  36d680:	2300      	movs	r3, #0
  36d682:	1c06      	adds	r6, r0, #0
  36d684:	f1db f9d2 	bl	548a2c <_ZN3vox9VoxEngine22Set3DEmitterParameteriERNS_13EmitterHandleEii>
  36d688:	68a2      	ldr	r2, [r4, #8]
  36d68a:	6863      	ldr	r3, [r4, #4]
  36d68c:	1c30      	adds	r0, r6, #0
  36d68e:	9200      	str	r2, [sp, #0]
  36d690:	1c29      	adds	r1, r5, #0
  36d692:	9a03      	ldr	r2, [sp, #12]
  36d694:	f1db fa22 	bl	548adc <_ZN3vox9VoxEngine20Set3DEmitterPositionERNS_13EmitterHandleEfff>
  36d698:	b006      	add	sp, #24
  36d69a:	bd70      	pop	{r4, r5, r6, pc}
