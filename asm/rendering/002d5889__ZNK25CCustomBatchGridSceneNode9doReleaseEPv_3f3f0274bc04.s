/* _ZNK25CCustomBatchGridSceneNode9doReleaseEPv
 * CCustomBatchGridSceneNode::doRelease(void*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66337
 * Address: 0x002d5889  Size: 0x2e
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchGridSceneNode
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66337
 * Status: analysis listing
 */

002d5888 <_ZNK25CCustomBatchGridSceneNode9doReleaseEPv>:
  2d5888:	b510      	push	{r4, lr}
  2d588a:	2396      	movs	r3, #150
  2d588c:	005b      	lsls	r3, r3, #1
  2d588e:	58c3      	ldr	r3, [r0, r3]
  2d5890:	1c02      	adds	r2, r0, #0
  2d5892:	6f18      	ldr	r0, [r3, #112]
  2d5894:	689b      	ldr	r3, [r3, #8]
  2d5896:	4348      	muls	r0, r1
  2d5898:	181b      	adds	r3, r3, r0
  2d589a:	6adb      	ldr	r3, [r3, #44]
  2d589c:	2b00      	cmp	r3, #0
  2d589e:	d003      	beq.n	2d58a8 <_ZNK25CCustomBatchGridSceneNode9doReleaseEPv+0x20>
  2d58a0:	2000      	movs	r0, #0
  2d58a2:	5e1b      	ldrsh	r3, [r3, r0]
  2d58a4:	2b01      	cmp	r3, #1
  2d58a6:	d001      	beq.n	2d58ac <_ZNK25CCustomBatchGridSceneNode9doReleaseEPv+0x24>
  2d58a8:	2001      	movs	r0, #1
  2d58aa:	bd10      	pop	{r4, pc}
  2d58ac:	2000      	movs	r0, #0
  2d58ae:	f7ff ffd1 	bl	2d5854 <_Z24DestroyCollisionCallbackiPvS_>
  2d58b2:	2000      	movs	r0, #0
  2d58b4:	e7f9      	b.n	2d58aa <_ZNK25CCustomBatchGridSceneNode9doReleaseEPv+0x22>
