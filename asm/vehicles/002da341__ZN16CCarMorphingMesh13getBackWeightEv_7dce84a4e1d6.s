/* _ZN16CCarMorphingMesh13getBackWeightEv
 * CCarMorphingMesh::getBackWeight()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46528
 * Address: 0x002da341  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CCarMorphingMesh; source-marker subsystem differs:rendering
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46528
 * Status: analysis listing
 */

002da340 <_ZN16CCarMorphingMesh13getBackWeightEv>:
  2da340:	6a43      	ldr	r3, [r0, #36]
  2da342:	6a82      	ldr	r2, [r0, #40]
  2da344:	2000      	movs	r0, #0
  2da346:	1ad2      	subs	r2, r2, r3
  2da348:	10d2      	asrs	r2, r2, #3
  2da34a:	2a02      	cmp	r2, #2
  2da34c:	d900      	bls.n	2da350 <_ZN16CCarMorphingMesh13getBackWeightEv+0x10>
  2da34e:	6958      	ldr	r0, [r3, #20]
  2da350:	4770      	bx	lr
