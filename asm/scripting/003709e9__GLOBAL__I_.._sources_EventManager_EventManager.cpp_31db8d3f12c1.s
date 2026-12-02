/* _GLOBAL__I_.._sources_EventManager_EventManager.cpp
 * global constructors keyed to .._sources_EventManager_EventManager.cpp
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16916
 * Address: 0x003709e9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:EventManager.cpp
 * Source file candidate: EventManager.cpp
 * Section: .text
 * Local source marker: (16903, 'EventManager.cpp')
 * Alias local source evidence: [(16903, 'EventManager.cpp')]
 * Alias symbol indices: 16916
 * Status: analysis listing
 */

003709e8 <_GLOBAL__I_.._sources_EventManager_EventManager.cpp>:
  3709e8:	b510      	push	{r4, lr}
  3709ea:	4c07      	ldr	r4, [pc, #28]	(370a08 <_GLOBAL__I_.._sources_EventManager_EventManager.cpp+0x20>)
  3709ec:	4b07      	ldr	r3, [pc, #28]	(370a0c <_GLOBAL__I_.._sources_EventManager_EventManager.cpp+0x24>)
  3709ee:	22fc      	movs	r2, #252
  3709f0:	447c      	add	r4, pc
  3709f2:	18e3      	adds	r3, r4, r3
  3709f4:	0592      	lsls	r2, r2, #22
  3709f6:	635a      	str	r2, [r3, #52]
  3709f8:	639a      	str	r2, [r3, #56]
  3709fa:	63da      	str	r2, [r3, #60]
  3709fc:	f7ff ffcc 	bl	370998 <_ZN12EventManager5setupEv>
  370a00:	4b03      	ldr	r3, [pc, #12]	(370a10 <_GLOBAL__I_.._sources_EventManager_EventManager.cpp+0x28>)
  370a02:	58e3      	ldr	r3, [r4, r3]
  370a04:	6018      	str	r0, [r3, #0]
  370a06:	bd10      	pop	{r4, pc}
  370a08:	00303194 	.word	0x00303194
  370a0c:	00437458 	.word	0x00437458
  370a10:	00000504 	.word	0x00000504
