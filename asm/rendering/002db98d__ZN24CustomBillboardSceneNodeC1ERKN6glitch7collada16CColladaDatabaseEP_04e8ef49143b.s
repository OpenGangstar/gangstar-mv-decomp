/* _ZN24CustomBillboardSceneNodeC1ERKN6glitch7collada16CColladaDatabaseEPNS1_5SNodeE
 * CustomBillboardSceneNode::CustomBillboardSceneNode(glitch::collada::CColladaDatabase const&, glitch::collada::SNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59296
 * Address: 0x002db98d  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomBillboardSceneNode
 * Source file candidate: CustomBillboardSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59296
 * Status: analysis listing
 */

002db98c <_ZN24CustomBillboardSceneNodeC1ERKN6glitch7collada16CColladaDatabaseEPNS1_5SNodeE>:
  2db98c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2db98e:	1c17      	adds	r7, r2, #0
  2db990:	22ea      	movs	r2, #234
  2db992:	1c0b      	adds	r3, r1, #0
  2db994:	0052      	lsls	r2, r2, #1
  2db996:	2101      	movs	r1, #1
  2db998:	4d1c      	ldr	r5, [pc, #112]	(2dba0c <_ZN24CustomBillboardSceneNodeC1ERKN6glitch7collada16CColladaDatabaseEPNS1_5SNodeE+0x80>)
  2db99a:	5081      	str	r1, [r0, r2]
  2db99c:	4a1c      	ldr	r2, [pc, #112]	(2dba10 <_ZN24CustomBillboardSceneNodeC1ERKN6glitch7collada16CColladaDatabaseEPNS1_5SNodeE+0x84>)
  2db99e:	447d      	add	r5, pc
  2db9a0:	26e8      	movs	r6, #232
  2db9a2:	58aa      	ldr	r2, [r5, r2]
  2db9a4:	0076      	lsls	r6, r6, #1
  2db9a6:	1c04      	adds	r4, r0, #0
  2db9a8:	3208      	adds	r2, #8
  2db9aa:	5182      	str	r2, [r0, r6]
  2db9ac:	4a19      	ldr	r2, [pc, #100]	(2dba14 <_ZN24CustomBillboardSceneNodeC1ERKN6glitch7collada16CColladaDatabaseEPNS1_5SNodeE+0x88>)
  2db9ae:	58a9      	ldr	r1, [r5, r2]
  2db9b0:	6bca      	ldr	r2, [r1, #60]
  2db9b2:	6002      	str	r2, [r0, #0]
  2db9b4:	3a0c      	subs	r2, #12
  2db9b6:	6c08      	ldr	r0, [r1, #64]
  2db9b8:	6812      	ldr	r2, [r2, #0]
  2db9ba:	3104      	adds	r1, #4
  2db9bc:	50a0      	str	r0, [r4, r2]
  2db9be:	1c1a      	adds	r2, r3, #0
  2db9c0:	1c20      	adds	r0, r4, #0
  2db9c2:	f1ba fdf9 	bl	4965b8 <_ZN6glitch7collada14CRootSceneNodeC2ERKNS0_16CColladaDatabaseE>
  2db9c6:	4b14      	ldr	r3, [pc, #80]	(2dba18 <_ZN24CustomBillboardSceneNodeC1ERKN6glitch7collada16CColladaDatabaseEPNS1_5SNodeE+0x8c>)
  2db9c8:	1c20      	adds	r0, r4, #0
  2db9ca:	2100      	movs	r1, #0
  2db9cc:	58eb      	ldr	r3, [r5, r3]
  2db9ce:	1c1a      	adds	r2, r3, #0
  2db9d0:	321c      	adds	r2, #28
  2db9d2:	3321      	adds	r3, #33
  2db9d4:	6022      	str	r2, [r4, #0]
  2db9d6:	33ff      	adds	r3, #255
  2db9d8:	22de      	movs	r2, #222
  2db9da:	51a3      	str	r3, [r4, r6]
  2db9dc:	0052      	lsls	r2, r2, #1
  2db9de:	2300      	movs	r3, #0
  2db9e0:	54a3      	strb	r3, [r4, r2]
  2db9e2:	4a0e      	ldr	r2, [pc, #56]	(2dba1c <_ZN24CustomBillboardSceneNodeC1ERKN6glitch7collada16CColladaDatabaseEPNS1_5SNodeE+0x90>)
  2db9e4:	54a3      	strb	r3, [r4, r2]
  2db9e6:	22e0      	movs	r2, #224
  2db9e8:	0052      	lsls	r2, r2, #1
  2db9ea:	50a3      	str	r3, [r4, r2]
  2db9ec:	22e2      	movs	r2, #226
  2db9ee:	0052      	lsls	r2, r2, #1
  2db9f0:	50a3      	str	r3, [r4, r2]
  2db9f2:	22e4      	movs	r2, #228
  2db9f4:	0052      	lsls	r2, r2, #1
  2db9f6:	50a3      	str	r3, [r4, r2]
  2db9f8:	22e6      	movs	r2, #230
  2db9fa:	0052      	lsls	r2, r2, #1
  2db9fc:	50a3      	str	r3, [r4, r2]
  2db9fe:	23a8      	movs	r3, #168
  2dba00:	005b      	lsls	r3, r3, #1
  2dba02:	50e7      	str	r7, [r4, r3]
  2dba04:	f7ff fdd4 	bl	2db5b0 <_ZN24CustomBillboardSceneNode9setParentEPN6glitch5scene10ISceneNodeE>
  2dba08:	1c20      	adds	r0, r4, #0
  2dba0a:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2dba0c:	003981e6 	.word	0x003981e6
  2dba10:	00001f2c 	.word	0x00001f2c
  2dba14:	000027f0 	.word	0x000027f0
  2dba18:	00003658 	.word	0x00003658
  2dba1c:	000001bd 	.word	0x000001bd
