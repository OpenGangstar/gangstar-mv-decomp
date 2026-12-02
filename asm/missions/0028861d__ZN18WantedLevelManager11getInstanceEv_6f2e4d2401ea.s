/* _ZN18WantedLevelManager11getInstanceEv
 * WantedLevelManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67035
 * Address: 0x0028861d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67035
 * Status: analysis listing
 */

0028861c <_ZN18WantedLevelManager11getInstanceEv>:
  28861c:	b570      	push	{r4, r5, r6, lr}
  28861e:	4b0a      	ldr	r3, [pc, #40]	(288648 <_ZN18WantedLevelManager11getInstanceEv+0x2c>)
  288620:	4a0a      	ldr	r2, [pc, #40]	(28864c <_ZN18WantedLevelManager11getInstanceEv+0x30>)
  288622:	447b      	add	r3, pc
  288624:	589d      	ldr	r5, [r3, r2]
  288626:	682c      	ldr	r4, [r5, #0]
  288628:	2c00      	cmp	r4, #0
  28862a:	d001      	beq.n	288630 <_ZN18WantedLevelManager11getInstanceEv+0x14>
  28862c:	1c20      	adds	r0, r4, #0
  28862e:	bd70      	pop	{r4, r5, r6, pc}
  288630:	4907      	ldr	r1, [pc, #28]	(288650 <_ZN18WantedLevelManager11getInstanceEv+0x34>)
  288632:	226f      	movs	r2, #111
  288634:	2068      	movs	r0, #104
  288636:	1859      	adds	r1, r3, r1
  288638:	2301      	movs	r3, #1
  28863a:	f7f8 ff71 	bl	281520 <_Z11CustomAllocjPKcii>
  28863e:	1c04      	adds	r4, r0, #0
  288640:	f041 fe66 	bl	2ca310 <_ZN18WantedLevelManagerC1Ev>
  288644:	602c      	str	r4, [r5, #0]
  288646:	e7f1      	b.n	28862c <_ZN18WantedLevelManager11getInstanceEv+0x10>
  288648:	003eb562 	.word	0x003eb562
  28864c:	00001fe4 	.word	0x00001fe4
  288650:	fff43d2c 	.word	0xfff43d2c
