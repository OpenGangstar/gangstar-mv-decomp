/* _ZN14GameObjectListC2Ev
 * GameObjectList::GameObjectList()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52749
 * Address: 0x0029d3f5  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: GameObjectList.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52749
 * Status: analysis listing
 */

0029d3f4 <_ZN14GameObjectListC2Ev>:
  29d3f4:	4b04      	ldr	r3, [pc, #16]	(29d408 <_ZN14GameObjectListC2Ev+0x14>)
  29d3f6:	4a05      	ldr	r2, [pc, #20]	(29d40c <_ZN14GameObjectListC2Ev+0x18>)
  29d3f8:	447b      	add	r3, pc
  29d3fa:	589a      	ldr	r2, [r3, r2]
  29d3fc:	2300      	movs	r3, #0
  29d3fe:	6043      	str	r3, [r0, #4]
  29d400:	3208      	adds	r2, #8
  29d402:	6002      	str	r2, [r0, #0]
  29d404:	6083      	str	r3, [r0, #8]
  29d406:	4770      	bx	lr
  29d408:	003d678c 	.word	0x003d678c
  29d40c:	00000798 	.word	0x00000798
