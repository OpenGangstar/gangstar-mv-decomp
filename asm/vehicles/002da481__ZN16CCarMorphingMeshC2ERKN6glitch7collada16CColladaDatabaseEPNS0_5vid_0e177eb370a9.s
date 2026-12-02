/* _ZN16CCarMorphingMeshC2ERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverERNS1_11SControllerEPNS1_14CRootSceneNodeE
 * CCarMorphingMesh::CCarMorphingMesh(glitch::collada::CColladaDatabase const&, glitch::video::IVideoDriver*, glitch::collada::SController&, glitch::collada::CRootSceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64935
 * Address: 0x002da481  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CCarMorphingMesh; source-marker subsystem differs:rendering
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64935
 * Status: analysis listing
 */

002da480 <_ZN16CCarMorphingMeshC2ERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverERNS1_11SControllerEPNS1_14CRootSceneNodeE>:
  2da480:	b530      	push	{r4, r5, lr}
  2da482:	b083      	sub	sp, #12
  2da484:	1c04      	adds	r4, r0, #0
  2da486:	9806      	ldr	r0, [sp, #24]
  2da488:	4d07      	ldr	r5, [pc, #28]	(2da4a8 <_ZN16CCarMorphingMeshC2ERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverERNS1_11SControllerEPNS1_14CRootSceneNodeE+0x28>)
  2da48a:	9000      	str	r0, [sp, #0]
  2da48c:	1c20      	adds	r0, r4, #0
  2da48e:	f1b0 ff87 	bl	48b3a0 <_ZN6glitch7collada13CMorphingMeshC2ERKNS0_16CColladaDatabaseEPNS_5video12IVideoDriverERNS0_11SControllerEPNS0_14CRootSceneNodeE>
  2da492:	4b06      	ldr	r3, [pc, #24]	(2da4ac <_ZN16CCarMorphingMeshC2ERKN6glitch7collada16CColladaDatabaseEPNS0_5video12IVideoDriverERNS1_11SControllerEPNS1_14CRootSceneNodeE+0x2c>)
  2da494:	447d      	add	r5, pc
  2da496:	2201      	movs	r2, #1
  2da498:	58eb      	ldr	r3, [r5, r3]
  2da49a:	b003      	add	sp, #12
  2da49c:	1c20      	adds	r0, r4, #0
  2da49e:	3308      	adds	r3, #8
  2da4a0:	6023      	str	r3, [r4, #0]
  2da4a2:	2340      	movs	r3, #64
  2da4a4:	54e2      	strb	r2, [r4, r3]
  2da4a6:	bd30      	pop	{r4, r5, pc}
  2da4a8:	003996f0 	.word	0x003996f0
  2da4ac:	00002054 	.word	0x00002054
