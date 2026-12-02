/* _ZNK13CameraManager6getFOVEv
 * CameraManager::getFOV() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50612
 * Address: 0x00350281  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50612
 * Status: analysis listing
 */

00350280 <_ZNK13CameraManager6getFOVEv>:
  350280:	b510      	push	{r4, lr}
  350282:	6800      	ldr	r0, [r0, #0]
  350284:	2394      	movs	r3, #148
  350286:	005b      	lsls	r3, r3, #1
  350288:	6802      	ldr	r2, [r0, #0]
  35028a:	58d3      	ldr	r3, [r2, r3]
  35028c:	4798      	blx	r3
  35028e:	4902      	ldr	r1, [pc, #8]	(350298 <_ZNK13CameraManager6getFOVEv+0x18>)
  350290:	f72e ef7c 	blx	27f18c <_stack+0x1ff18c>
  350294:	bd10      	pop	{r4, pc}
  350296:	46c0      	nop			(mov r8, r8)
  350298:	42652ee0 	.word	0x42652ee0
