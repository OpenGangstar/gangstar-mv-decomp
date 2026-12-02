/* _ZN14GameObjectListD1Ev
 * GameObjectList::~GameObjectList()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57996
 * Address: 0x0029d4f1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: GameObjectList.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57996
 * Status: analysis listing
 */

0029d4f0 <_ZN14GameObjectListD1Ev>:
  29d4f0:	b510      	push	{r4, lr}
  29d4f2:	4b05      	ldr	r3, [pc, #20]	(29d508 <_ZN14GameObjectListD1Ev+0x18>)
  29d4f4:	4a05      	ldr	r2, [pc, #20]	(29d50c <_ZN14GameObjectListD1Ev+0x1c>)
  29d4f6:	1c04      	adds	r4, r0, #0
  29d4f8:	447b      	add	r3, pc
  29d4fa:	589a      	ldr	r2, [r3, r2]
  29d4fc:	3208      	adds	r2, #8
  29d4fe:	6002      	str	r2, [r0, #0]
  29d500:	f7ff ffe6 	bl	29d4d0 <_ZN14GameObjectList5ClearEv>
  29d504:	1c20      	adds	r0, r4, #0
  29d506:	bd10      	pop	{r4, pc}
  29d508:	003d668c 	.word	0x003d668c
  29d50c:	00000798 	.word	0x00000798
