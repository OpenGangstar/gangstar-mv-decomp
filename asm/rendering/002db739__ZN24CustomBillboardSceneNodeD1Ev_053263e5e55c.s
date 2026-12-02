/* _ZN24CustomBillboardSceneNodeD1Ev
 * CustomBillboardSceneNode::~CustomBillboardSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50583
 * Address: 0x002db739  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomBillboardSceneNode
 * Source file candidate: CustomBillboardSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50583
 * Status: analysis listing
 */

002db738 <_ZN24CustomBillboardSceneNodeD1Ev>:
  2db738:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2db73a:	4d0f      	ldr	r5, [pc, #60]	(2db778 <_ZN24CustomBillboardSceneNodeD1Ev+0x40>)
  2db73c:	4b0f      	ldr	r3, [pc, #60]	(2db77c <_ZN24CustomBillboardSceneNodeD1Ev+0x44>)
  2db73e:	4e10      	ldr	r6, [pc, #64]	(2db780 <_ZN24CustomBillboardSceneNodeD1Ev+0x48>)
  2db740:	447d      	add	r5, pc
  2db742:	58eb      	ldr	r3, [r5, r3]
  2db744:	59ae      	ldr	r6, [r5, r6]
  2db746:	27e8      	movs	r7, #232
  2db748:	1c1a      	adds	r2, r3, #0
  2db74a:	3321      	adds	r3, #33
  2db74c:	007f      	lsls	r7, r7, #1
  2db74e:	321c      	adds	r2, #28
  2db750:	33ff      	adds	r3, #255
  2db752:	6002      	str	r2, [r0, #0]
  2db754:	1d31      	adds	r1, r6, #4
  2db756:	51c3      	str	r3, [r0, r7]
  2db758:	1c04      	adds	r4, r0, #0
  2db75a:	f1bb fa79 	bl	496c50 <_ZN6glitch7collada14CRootSceneNodeD2Ev>
  2db75e:	6bf3      	ldr	r3, [r6, #60]
  2db760:	6c32      	ldr	r2, [r6, #64]
  2db762:	1c20      	adds	r0, r4, #0
  2db764:	6023      	str	r3, [r4, #0]
  2db766:	3b0c      	subs	r3, #12
  2db768:	681b      	ldr	r3, [r3, #0]
  2db76a:	50e2      	str	r2, [r4, r3]
  2db76c:	4b05      	ldr	r3, [pc, #20]	(2db784 <_ZN24CustomBillboardSceneNodeD1Ev+0x4c>)
  2db76e:	58eb      	ldr	r3, [r5, r3]
  2db770:	3308      	adds	r3, #8
  2db772:	51e3      	str	r3, [r4, r7]
  2db774:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2db776:	46c0      	nop			(mov r8, r8)
  2db778:	00398444 	.word	0x00398444
  2db77c:	00003658 	.word	0x00003658
  2db780:	000027f0 	.word	0x000027f0
  2db784:	00001f2c 	.word	0x00001f2c
