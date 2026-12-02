/* _ZN12SoundManager24convertVisual3DToSound3DERKN6glitch4core8vector3dIfEE
 * SoundManager::convertVisual3DToSound3D(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50916
 * Address: 0x0036e349  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50916
 * Status: analysis listing
 */

0036e348 <_ZN12SoundManager24convertVisual3DToSound3DERKN6glitch4core8vector3dIfEE>:
  36e348:	680b      	ldr	r3, [r1, #0]
  36e34a:	6003      	str	r3, [r0, #0]
  36e34c:	684b      	ldr	r3, [r1, #4]
  36e34e:	6043      	str	r3, [r0, #4]
  36e350:	688b      	ldr	r3, [r1, #8]
  36e352:	6083      	str	r3, [r0, #8]
  36e354:	4770      	bx	lr
