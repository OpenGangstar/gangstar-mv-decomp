/* _ZN21CustomSkyBoxSceneNode11getMaterialEj
 * CustomSkyBoxSceneNode::getMaterial(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61530
 * Address: 0x002dcf15  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61530
 * Status: analysis listing
 */

002dcf14 <_ZN21CustomSkyBoxSceneNode11getMaterialEj>:
  2dcf14:	22ab      	movs	r2, #171
  2dcf16:	00d2      	lsls	r2, r2, #3
  2dcf18:	1c03      	adds	r3, r0, #0
  2dcf1a:	1880      	adds	r0, r0, r2
  2dcf1c:	2900      	cmp	r1, #0
  2dcf1e:	d101      	bne.n	2dcf24 <_ZN21CustomSkyBoxSceneNode11getMaterialEj+0x10>
  2dcf20:	3204      	adds	r2, #4
  2dcf22:	1898      	adds	r0, r3, r2
  2dcf24:	4770      	bx	lr
