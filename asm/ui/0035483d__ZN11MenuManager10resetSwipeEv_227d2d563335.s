/* _ZN11MenuManager10resetSwipeEv
 * MenuManager::resetSwipe()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57886
 * Address: 0x0035483d  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57886
 * Status: analysis listing
 */

0035483c <_ZN11MenuManager10resetSwipeEv>:
  35483c:	4b09      	ldr	r3, [pc, #36]	(354864 <_ZN11MenuManager10resetSwipeEv+0x28>)
  35483e:	4a0a      	ldr	r2, [pc, #40]	(354868 <_ZN11MenuManager10resetSwipeEv+0x2c>)
  354840:	447b      	add	r3, pc
  354842:	5899      	ldr	r1, [r3, r2]
  354844:	2201      	movs	r2, #1
  354846:	4252      	negs	r2, r2
  354848:	600a      	str	r2, [r1, #0]
  35484a:	4908      	ldr	r1, [pc, #32]	(35486c <_ZN11MenuManager10resetSwipeEv+0x30>)
  35484c:	5859      	ldr	r1, [r3, r1]
  35484e:	600a      	str	r2, [r1, #0]
  354850:	4907      	ldr	r1, [pc, #28]	(354870 <_ZN11MenuManager10resetSwipeEv+0x34>)
  354852:	5859      	ldr	r1, [r3, r1]
  354854:	600a      	str	r2, [r1, #0]
  354856:	4907      	ldr	r1, [pc, #28]	(354874 <_ZN11MenuManager10resetSwipeEv+0x38>)
  354858:	5859      	ldr	r1, [r3, r1]
  35485a:	600a      	str	r2, [r1, #0]
  35485c:	4906      	ldr	r1, [pc, #24]	(354878 <_ZN11MenuManager10resetSwipeEv+0x3c>)
  35485e:	585b      	ldr	r3, [r3, r1]
  354860:	601a      	str	r2, [r3, #0]
  354862:	4770      	bx	lr
  354864:	0031f344 	.word	0x0031f344
  354868:	000005a0 	.word	0x000005a0
  35486c:	00003498 	.word	0x00003498
  354870:	00002bc4 	.word	0x00002bc4
  354874:	000022c8 	.word	0x000022c8
  354878:	000022b0 	.word	0x000022b0
