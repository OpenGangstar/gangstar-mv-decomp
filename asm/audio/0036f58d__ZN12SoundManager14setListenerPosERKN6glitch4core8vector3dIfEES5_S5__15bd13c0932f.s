/* _ZN12SoundManager14setListenerPosERKN6glitch4core8vector3dIfEES5_S5_
 * SoundManager::setListenerPos(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47717
 * Address: 0x0036f58d  Size: 0x36
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47717
 * Status: analysis listing
 */

0036f58c <_ZN12SoundManager14setListenerPosERKN6glitch4core8vector3dIfEES5_S5_>:
  36f58c:	b5f0      	push	{r4, r5, r6, r7, lr}
  36f58e:	b085      	sub	sp, #20
  36f590:	1c15      	adds	r5, r2, #0
  36f592:	1c0e      	adds	r6, r1, #0
  36f594:	1c1c      	adds	r4, r3, #0
  36f596:	f1d9 ff2b 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36f59a:	6831      	ldr	r1, [r6, #0]
  36f59c:	6872      	ldr	r2, [r6, #4]
  36f59e:	68b3      	ldr	r3, [r6, #8]
  36f5a0:	1c07      	adds	r7, r0, #0
  36f5a2:	f1d9 f9c7 	bl	548934 <_ZN3vox9VoxEngine21Set3DListenerPositionEfff>
  36f5a6:	6820      	ldr	r0, [r4, #0]
  36f5a8:	6829      	ldr	r1, [r5, #0]
  36f5aa:	686a      	ldr	r2, [r5, #4]
  36f5ac:	9000      	str	r0, [sp, #0]
  36f5ae:	6860      	ldr	r0, [r4, #4]
  36f5b0:	68ab      	ldr	r3, [r5, #8]
  36f5b2:	9001      	str	r0, [sp, #4]
  36f5b4:	68a0      	ldr	r0, [r4, #8]
  36f5b6:	9002      	str	r0, [sp, #8]
  36f5b8:	1c38      	adds	r0, r7, #0
  36f5ba:	f1d9 f993 	bl	5488e4 <_ZN3vox9VoxEngine24Set3DListenerOrientationEffffff>
  36f5be:	b005      	add	sp, #20
  36f5c0:	bdf0      	pop	{r4, r5, r6, r7, pc}
