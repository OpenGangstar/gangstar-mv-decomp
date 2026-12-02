/* _ZN16CCarMorphingMeshC1ERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverERNS1_11SControllerEPNS1_14CRootSceneNodeE
 * CCarMorphingMesh::CCarMorphingMesh(glitch::collada::CColladaDatabase const&, glitch::video::IVideoDriver*, glitch::collada::SController&, glitch::collada::CRootSceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63332
 * Address: 0x002da451  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CCarMorphingMesh; source-marker subsystem differs:rendering
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63332
 * Status: analysis listing
 */

002da450 <_ZN16CCarMorphingMeshC1ERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverERNS1_11SControllerEPNS1_14CRootSceneNodeE>:
  2da450:	b530      	push	{r4, r5, lr}
  2da452:	b083      	sub	sp, #12
  2da454:	1c04      	adds	r4, r0, #0
  2da456:	9806      	ldr	r0, [sp, #24]
  2da458:	4d07      	ldr	r5, [pc, #28]	(2da478 <_ZN16CCarMorphingMeshC1ERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverERNS1_11SControllerEPNS1_14CRootSceneNodeE+0x28>)
  2da45a:	9000      	str	r0, [sp, #0]
  2da45c:	1c20      	adds	r0, r4, #0
  2da45e:	f1b0 ff9f 	bl	48b3a0 <_ZN6glitch7collada13CMorphingMeshC2ERKNS0_16CColladaDatabaseEPNS_5video12IVideoDriverERNS0_11SControllerEPNS0_14CRootSceneNodeE>
  2da462:	4b06      	ldr	r3, [pc, #24]	(2da47c <_ZN16CCarMorphingMeshC1ERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverERNS1_11SControllerEPNS1_14CRootSceneNodeE+0x2c>)
  2da464:	447d      	add	r5, pc
  2da466:	2201      	movs	r2, #1
  2da468:	58eb      	ldr	r3, [r5, r3]
  2da46a:	b003      	add	sp, #12
  2da46c:	1c20      	adds	r0, r4, #0
  2da46e:	3308      	adds	r3, #8
  2da470:	6023      	str	r3, [r4, #0]
  2da472:	2340      	movs	r3, #64
  2da474:	54e2      	strb	r2, [r4, r3]
  2da476:	bd30      	pop	{r4, r5, pc}
  2da478:	00399720 	.word	0x00399720
  2da47c:	00002054 	.word	0x00002054
