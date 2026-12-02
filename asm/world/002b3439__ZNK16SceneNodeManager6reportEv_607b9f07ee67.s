/* _ZNK16SceneNodeManager6reportEv
 * SceneNodeManager::report() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49080
 * Address: 0x002b3439  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49080
 * Status: analysis listing
 */

002b3438 <_ZNK16SceneNodeManager6reportEv>:
  2b3438:	b510      	push	{r4, lr}
  2b343a:	f7ce ffe5 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b343e:	4b03      	ldr	r3, [pc, #12]	(2b344c <_ZNK16SceneNodeManager6reportEv+0x14>)
  2b3440:	58c3      	ldr	r3, [r0, r3]
  2b3442:	6a18      	ldr	r0, [r3, #32]
  2b3444:	6803      	ldr	r3, [r0, #0]
  2b3446:	68db      	ldr	r3, [r3, #12]
  2b3448:	4798      	blx	r3
  2b344a:	bd10      	pop	{r4, pc}
  2b344c:	000179bc 	.word	0x000179bc
