/* _ZNK13CameraManager10hasEnteredEv
 * CameraManager::hasEntered() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51561
 * Address: 0x00350315  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51561
 * Status: analysis listing
 */

00350314 <_ZNK13CameraManager10hasEnteredEv>:
  350314:	6882      	ldr	r2, [r0, #8]
  350316:	2320      	movs	r3, #32
  350318:	5cd0      	ldrb	r0, [r2, r3]
  35031a:	4770      	bx	lr
