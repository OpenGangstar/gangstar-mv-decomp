/* _ZNK13CameraManager9getTargetEv
 * CameraManager::getTarget() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70120
 * Address: 0x00350255  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70120
 * Status: analysis listing
 */

00350254 <_ZNK13CameraManager9getTargetEv>:
  350254:	6883      	ldr	r3, [r0, #8]
  350256:	2000      	movs	r0, #0
  350258:	2b00      	cmp	r3, #0
  35025a:	d000      	beq.n	35025e <_ZNK13CameraManager9getTargetEv+0xa>
  35025c:	6858      	ldr	r0, [r3, #4]
  35025e:	4770      	bx	lr
