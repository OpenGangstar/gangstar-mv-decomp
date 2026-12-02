/* _ZN17GameObjectManager5ClearEv
 * GameObjectManager::Clear()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53854
 * Address: 0x0029da11  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53854
 * Status: analysis listing
 */

0029da10 <_ZN17GameObjectManager5ClearEv>:
  29da10:	b570      	push	{r4, r5, r6, lr}
  29da12:	4c10      	ldr	r4, [pc, #64]	(29da54 <_ZN17GameObjectManager5ClearEv+0x44>)
  29da14:	4e10      	ldr	r6, [pc, #64]	(29da58 <_ZN17GameObjectManager5ClearEv+0x48>)
  29da16:	1c05      	adds	r5, r0, #0
  29da18:	447c      	add	r4, pc
  29da1a:	59a3      	ldr	r3, [r4, r6]
  29da1c:	681b      	ldr	r3, [r3, #0]
  29da1e:	2b00      	cmp	r3, #0
  29da20:	d00d      	beq.n	29da3e <_ZN17GameObjectManager5ClearEv+0x2e>
  29da22:	2383      	movs	r3, #131
  29da24:	00db      	lsls	r3, r3, #3
  29da26:	18c0      	adds	r0, r0, r3
  29da28:	f7ff fd52 	bl	29d4d0 <_ZN14GameObjectList5ClearEv>
  29da2c:	4b0b      	ldr	r3, [pc, #44]	(29da5c <_ZN17GameObjectManager5ClearEv+0x4c>)
  29da2e:	18e8      	adds	r0, r5, r3
  29da30:	f7ff fd4e 	bl	29d4d0 <_ZN14GameObjectList5ClearEv>
  29da34:	2386      	movs	r3, #134
  29da36:	00db      	lsls	r3, r3, #3
  29da38:	18e8      	adds	r0, r5, r3
  29da3a:	f7ff fd49 	bl	29d4d0 <_ZN14GameObjectList5ClearEv>
  29da3e:	2d00      	cmp	r5, #0
  29da40:	d003      	beq.n	29da4a <_ZN17GameObjectManager5ClearEv+0x3a>
  29da42:	682b      	ldr	r3, [r5, #0]
  29da44:	1c28      	adds	r0, r5, #0
  29da46:	685b      	ldr	r3, [r3, #4]
  29da48:	4798      	blx	r3
  29da4a:	59a3      	ldr	r3, [r4, r6]
  29da4c:	2200      	movs	r2, #0
  29da4e:	601a      	str	r2, [r3, #0]
  29da50:	bd70      	pop	{r4, r5, r6, pc}
  29da52:	46c0      	nop			(mov r8, r8)
  29da54:	003d616c 	.word	0x003d616c
  29da58:	000021ac 	.word	0x000021ac
  29da5c:	00000424 	.word	0x00000424
