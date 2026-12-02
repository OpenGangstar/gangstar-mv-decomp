/* _ZTv0_n24_N11MyBillboardD0Ev
 * virtual thunk to MyBillboard::~MyBillboard()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50069
 * Address: 0x002de8cd  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:MyBillboard
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50069
 * Status: analysis listing
 */

002de8cc <_ZTv0_n24_N11MyBillboardD0Ev>:
  2de8cc:	b510      	push	{r4, lr}
  2de8ce:	6803      	ldr	r3, [r0, #0]
  2de8d0:	3b18      	subs	r3, #24
  2de8d2:	681b      	ldr	r3, [r3, #0]
  2de8d4:	18c0      	adds	r0, r0, r3
  2de8d6:	f7ff ffcd 	bl	2de874 <_ZN11MyBillboardD0Ev>
  2de8da:	bd10      	pop	{r4, pc}
