/* _ZN13CameraManager9setTargetEP11LevelObject
 * CameraManager::setTarget(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61319
 * Address: 0x00350249  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61319
 * Status: analysis listing
 */

00350248 <_ZN13CameraManager9setTargetEP11LevelObject>:
  350248:	6883      	ldr	r3, [r0, #8]
  35024a:	2b00      	cmp	r3, #0
  35024c:	d000      	beq.n	350250 <_ZN13CameraManager9setTargetEP11LevelObject+0x8>
  35024e:	6059      	str	r1, [r3, #4]
  350250:	4770      	bx	lr
