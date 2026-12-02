/* _ZN16CCarMorphingMesh14addFrontWeightEf
 * CCarMorphingMesh::addFrontWeight(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66484
 * Address: 0x002da355  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CCarMorphingMesh; source-marker subsystem differs:rendering
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66484
 * Status: analysis listing
 */

002da354 <_ZN16CCarMorphingMesh14addFrontWeightEf>:
  2da354:	b570      	push	{r4, r5, r6, lr}
  2da356:	1c0d      	adds	r5, r1, #0
  2da358:	1c04      	adds	r4, r0, #0
  2da35a:	f7ff ffed 	bl	2da338 <_ZN16CCarMorphingMesh14getFrontWeightEv>
  2da35e:	1c29      	adds	r1, r5, #0
  2da360:	f7a4 ee3c 	blx	27efdc <_stack+0x1fefdc>
  2da364:	1c01      	adds	r1, r0, #0
  2da366:	1c20      	adds	r0, r4, #0
  2da368:	f7ff ffa8 	bl	2da2bc <_ZN16CCarMorphingMesh14setFrontWeightEf>
  2da36c:	bd70      	pop	{r4, r5, r6, pc}
