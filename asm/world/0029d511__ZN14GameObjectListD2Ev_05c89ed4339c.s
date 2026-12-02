/* _ZN14GameObjectListD2Ev
 * GameObjectList::~GameObjectList()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69305
 * Address: 0x0029d511  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectList
 * Source file candidate: GameObjectList.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69305
 * Status: analysis listing
 */

0029d510 <_ZN14GameObjectListD2Ev>:
  29d510:	b510      	push	{r4, lr}
  29d512:	4b05      	ldr	r3, [pc, #20]	(29d528 <_ZN14GameObjectListD2Ev+0x18>)
  29d514:	4a05      	ldr	r2, [pc, #20]	(29d52c <_ZN14GameObjectListD2Ev+0x1c>)
  29d516:	1c04      	adds	r4, r0, #0
  29d518:	447b      	add	r3, pc
  29d51a:	589a      	ldr	r2, [r3, r2]
  29d51c:	3208      	adds	r2, #8
  29d51e:	6002      	str	r2, [r0, #0]
  29d520:	f7ff ffd6 	bl	29d4d0 <_ZN14GameObjectList5ClearEv>
  29d524:	1c20      	adds	r0, r4, #0
  29d526:	bd10      	pop	{r4, pc}
  29d528:	003d666c 	.word	0x003d666c
  29d52c:	00000798 	.word	0x00000798
