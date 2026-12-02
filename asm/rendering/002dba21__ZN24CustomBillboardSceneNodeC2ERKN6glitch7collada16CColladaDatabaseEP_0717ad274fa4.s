/* _ZN24CustomBillboardSceneNodeC2ERKN6glitch7collada16CColladaDatabaseEPNS1_5SNodeE
 * CustomBillboardSceneNode::CustomBillboardSceneNode(glitch::collada::CColladaDatabase const&, glitch::collada::SNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52822
 * Address: 0x002dba21  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomBillboardSceneNode
 * Source file candidate: CustomBillboardSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52822
 * Status: analysis listing
 */

002dba20 <_ZN24CustomBillboardSceneNodeC2ERKN6glitch7collada16CColladaDatabaseEPNS1_5SNodeE>:
  2dba20:	b570      	push	{r4, r5, r6, lr}
  2dba22:	1c0d      	adds	r5, r1, #0
  2dba24:	3104      	adds	r1, #4
  2dba26:	1c04      	adds	r4, r0, #0
  2dba28:	1c1e      	adds	r6, r3, #0
  2dba2a:	f1ba fdc5 	bl	4965b8 <_ZN6glitch7collada14CRootSceneNodeC2ERKNS0_16CColladaDatabaseE>
  2dba2e:	682b      	ldr	r3, [r5, #0]
  2dba30:	1c20      	adds	r0, r4, #0
  2dba32:	2100      	movs	r1, #0
  2dba34:	6023      	str	r3, [r4, #0]
  2dba36:	3b1c      	subs	r3, #28
  2dba38:	6b6a      	ldr	r2, [r5, #52]
  2dba3a:	681b      	ldr	r3, [r3, #0]
  2dba3c:	50e2      	str	r2, [r4, r3]
  2dba3e:	6823      	ldr	r3, [r4, #0]
  2dba40:	6baa      	ldr	r2, [r5, #56]
  2dba42:	3b0c      	subs	r3, #12
  2dba44:	681b      	ldr	r3, [r3, #0]
  2dba46:	50e2      	str	r2, [r4, r3]
  2dba48:	22de      	movs	r2, #222
  2dba4a:	2300      	movs	r3, #0
  2dba4c:	0052      	lsls	r2, r2, #1
  2dba4e:	54a3      	strb	r3, [r4, r2]
  2dba50:	4a0a      	ldr	r2, [pc, #40]	(2dba7c <_ZN24CustomBillboardSceneNodeC2ERKN6glitch7collada16CColladaDatabaseEPNS1_5SNodeE+0x5c>)
  2dba52:	54a3      	strb	r3, [r4, r2]
  2dba54:	22e0      	movs	r2, #224
  2dba56:	0052      	lsls	r2, r2, #1
  2dba58:	50a3      	str	r3, [r4, r2]
  2dba5a:	22e2      	movs	r2, #226
  2dba5c:	0052      	lsls	r2, r2, #1
  2dba5e:	50a3      	str	r3, [r4, r2]
  2dba60:	22e4      	movs	r2, #228
  2dba62:	0052      	lsls	r2, r2, #1
  2dba64:	50a3      	str	r3, [r4, r2]
  2dba66:	22e6      	movs	r2, #230
  2dba68:	0052      	lsls	r2, r2, #1
  2dba6a:	50a3      	str	r3, [r4, r2]
  2dba6c:	23a8      	movs	r3, #168
  2dba6e:	005b      	lsls	r3, r3, #1
  2dba70:	50e6      	str	r6, [r4, r3]
  2dba72:	f7ff fd9d 	bl	2db5b0 <_ZN24CustomBillboardSceneNode9setParentEPN6glitch5scene10ISceneNodeE>
  2dba76:	1c20      	adds	r0, r4, #0
  2dba78:	bd70      	pop	{r4, r5, r6, pc}
  2dba7a:	46c0      	nop			(mov r8, r8)
  2dba7c:	000001bd 	.word	0x000001bd
