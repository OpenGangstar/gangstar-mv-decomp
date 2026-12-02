/* _ZN16CCarMorphingMeshD1Ev
 * CCarMorphingMesh::~CCarMorphingMesh()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68923
 * Address: 0x002da4b1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CCarMorphingMesh; source-marker subsystem differs:rendering
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68923
 * Status: analysis listing
 */

002da4b0 <_ZN16CCarMorphingMeshD1Ev>:
  2da4b0:	b510      	push	{r4, lr}
  2da4b2:	4b05      	ldr	r3, [pc, #20]	(2da4c8 <_ZN16CCarMorphingMeshD1Ev+0x18>)
  2da4b4:	4a05      	ldr	r2, [pc, #20]	(2da4cc <_ZN16CCarMorphingMeshD1Ev+0x1c>)
  2da4b6:	1c04      	adds	r4, r0, #0
  2da4b8:	447b      	add	r3, pc
  2da4ba:	589a      	ldr	r2, [r3, r2]
  2da4bc:	3208      	adds	r2, #8
  2da4be:	6002      	str	r2, [r0, #0]
  2da4c0:	f1af fff4 	bl	48a4ac <_ZN6glitch7collada13CMorphingMeshD2Ev>
  2da4c4:	1c20      	adds	r0, r4, #0
  2da4c6:	bd10      	pop	{r4, pc}
  2da4c8:	003996cc 	.word	0x003996cc
  2da4cc:	00002054 	.word	0x00002054
