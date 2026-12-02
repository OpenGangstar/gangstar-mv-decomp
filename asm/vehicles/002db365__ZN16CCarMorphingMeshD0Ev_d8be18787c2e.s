/* _ZN16CCarMorphingMeshD0Ev
 * CCarMorphingMesh::~CCarMorphingMesh()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50654
 * Address: 0x002db365  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CCarMorphingMesh; source-marker subsystem differs:rendering
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50654
 * Status: analysis listing
 */

002db364 <_ZN16CCarMorphingMeshD0Ev>:
  2db364:	b510      	push	{r4, lr}
  2db366:	4b07      	ldr	r3, [pc, #28]	(2db384 <_ZN16CCarMorphingMeshD0Ev+0x20>)
  2db368:	4a07      	ldr	r2, [pc, #28]	(2db388 <_ZN16CCarMorphingMeshD0Ev+0x24>)
  2db36a:	1c04      	adds	r4, r0, #0
  2db36c:	447b      	add	r3, pc
  2db36e:	589a      	ldr	r2, [r3, r2]
  2db370:	3208      	adds	r2, #8
  2db372:	6002      	str	r2, [r0, #0]
  2db374:	f1af f89a 	bl	48a4ac <_ZN6glitch7collada13CMorphingMeshD2Ev>
  2db378:	1c20      	adds	r0, r4, #0
  2db37a:	f7a6 f853 	bl	281424 <_ZdlPv>
  2db37e:	1c20      	adds	r0, r4, #0
  2db380:	bd10      	pop	{r4, pc}
  2db382:	46c0      	nop			(mov r8, r8)
  2db384:	00398818 	.word	0x00398818
  2db388:	00002054 	.word	0x00002054
