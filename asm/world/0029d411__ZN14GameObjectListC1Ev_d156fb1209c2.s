/* _ZN14GameObjectListC1Ev
 * GameObjectList::GameObjectList()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70719
 * Address: 0x0029d411  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: GameObjectList.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70719
 * Status: analysis listing
 */

0029d410 <_ZN14GameObjectListC1Ev>:
  29d410:	4b04      	ldr	r3, [pc, #16]	(29d424 <_ZN14GameObjectListC1Ev+0x14>)
  29d412:	4a05      	ldr	r2, [pc, #20]	(29d428 <_ZN14GameObjectListC1Ev+0x18>)
  29d414:	447b      	add	r3, pc
  29d416:	589a      	ldr	r2, [r3, r2]
  29d418:	2300      	movs	r3, #0
  29d41a:	6043      	str	r3, [r0, #4]
  29d41c:	3208      	adds	r2, #8
  29d41e:	6002      	str	r2, [r0, #0]
  29d420:	6083      	str	r3, [r0, #8]
  29d422:	4770      	bx	lr
  29d424:	003d6770 	.word	0x003d6770
  29d428:	00000798 	.word	0x00000798
