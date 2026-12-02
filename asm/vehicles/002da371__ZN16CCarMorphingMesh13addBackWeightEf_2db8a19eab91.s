/* _ZN16CCarMorphingMesh13addBackWeightEf
 * CCarMorphingMesh::addBackWeight(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58786
 * Address: 0x002da371  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CCarMorphingMesh; source-marker subsystem differs:rendering
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58786
 * Status: analysis listing
 */

002da370 <_ZN16CCarMorphingMesh13addBackWeightEf>:
  2da370:	b570      	push	{r4, r5, r6, lr}
  2da372:	6a82      	ldr	r2, [r0, #40]
  2da374:	6a43      	ldr	r3, [r0, #36]
  2da376:	1c04      	adds	r4, r0, #0
  2da378:	1c0d      	adds	r5, r1, #0
  2da37a:	1ad3      	subs	r3, r2, r3
  2da37c:	10db      	asrs	r3, r3, #3
  2da37e:	2b02      	cmp	r3, #2
  2da380:	d908      	bls.n	2da394 <_ZN16CCarMorphingMesh13addBackWeightEf+0x24>
  2da382:	f7ff ffdd 	bl	2da340 <_ZN16CCarMorphingMesh13getBackWeightEv>
  2da386:	1c29      	adds	r1, r5, #0
  2da388:	f7a4 ee28 	blx	27efdc <_stack+0x1fefdc>
  2da38c:	1c01      	adds	r1, r0, #0
  2da38e:	1c20      	adds	r0, r4, #0
  2da390:	f7ff ffb0 	bl	2da2f4 <_ZN16CCarMorphingMesh13setBackWeightEf>
  2da394:	bd70      	pop	{r4, r5, r6, pc}
