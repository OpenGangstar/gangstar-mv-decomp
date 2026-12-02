/* _ZN17GameObjectManager8GetFirstEi
 * GameObjectManager::GetFirst(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47391
 * Address: 0x0029da61  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47391
 * Status: analysis listing
 */

0029da60 <_ZN17GameObjectManager8GetFirstEi>:
  29da60:	b510      	push	{r4, lr}
  29da62:	2900      	cmp	r1, #0
  29da64:	d105      	bne.n	29da72 <_ZN17GameObjectManager8GetFirstEi+0x12>
  29da66:	2383      	movs	r3, #131
  29da68:	00db      	lsls	r3, r3, #3
  29da6a:	18c0      	adds	r0, r0, r3
  29da6c:	f7ff fd2e 	bl	29d4cc <_ZNK14GameObjectList8GetFirstEv>
  29da70:	bd10      	pop	{r4, pc}
  29da72:	2901      	cmp	r1, #1
  29da74:	d004      	beq.n	29da80 <_ZN17GameObjectManager8GetFirstEi+0x20>
  29da76:	4b05      	ldr	r3, [pc, #20]	(29da8c <_ZN17GameObjectManager8GetFirstEi+0x2c>)
  29da78:	18c0      	adds	r0, r0, r3
  29da7a:	f7ff fd27 	bl	29d4cc <_ZNK14GameObjectList8GetFirstEv>
  29da7e:	e7f7      	b.n	29da70 <_ZN17GameObjectManager8GetFirstEi+0x10>
  29da80:	2386      	movs	r3, #134
  29da82:	00db      	lsls	r3, r3, #3
  29da84:	18c0      	adds	r0, r0, r3
  29da86:	f7ff fd21 	bl	29d4cc <_ZNK14GameObjectList8GetFirstEv>
  29da8a:	e7f1      	b.n	29da70 <_ZN17GameObjectManager8GetFirstEi+0x10>
  29da8c:	00000424 	.word	0x00000424
