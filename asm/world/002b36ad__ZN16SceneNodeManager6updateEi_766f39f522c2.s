/* _ZN16SceneNodeManager6updateEi
 * SceneNodeManager::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52673
 * Address: 0x002b36ad  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52673
 * Status: analysis listing
 */

002b36ac <_ZN16SceneNodeManager6updateEi>:
  2b36ac:	b510      	push	{r4, lr}
  2b36ae:	2385      	movs	r3, #133
  2b36b0:	00db      	lsls	r3, r3, #3
  2b36b2:	58c2      	ldr	r2, [r0, r3]
  2b36b4:	2a00      	cmp	r2, #0
  2b36b6:	dd05      	ble.n	2b36c4 <_ZN16SceneNodeManager6updateEi+0x18>
  2b36b8:	4b05      	ldr	r3, [pc, #20]	(2b36d0 <_ZN16SceneNodeManager6updateEi+0x24>)
  2b36ba:	58c4      	ldr	r4, [r0, r3]
  2b36bc:	1a61      	subs	r1, r4, r1
  2b36be:	50c1      	str	r1, [r0, r3]
  2b36c0:	2900      	cmp	r1, #0
  2b36c2:	db00      	blt.n	2b36c6 <_ZN16SceneNodeManager6updateEi+0x1a>
  2b36c4:	bd10      	pop	{r4, pc}
  2b36c6:	50c2      	str	r2, [r0, r3]
  2b36c8:	2100      	movs	r1, #0
  2b36ca:	f7ff ff77 	bl	2b35bc <_ZN16SceneNodeManager14reclaimGarbageEb>
  2b36ce:	e7f9      	b.n	2b36c4 <_ZN16SceneNodeManager6updateEi+0x18>
  2b36d0:	00000424 	.word	0x00000424
