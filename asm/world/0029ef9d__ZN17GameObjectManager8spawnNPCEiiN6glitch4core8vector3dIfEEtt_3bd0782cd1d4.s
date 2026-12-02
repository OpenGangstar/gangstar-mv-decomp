/* _ZN17GameObjectManager8spawnNPCEiiN6glitch4core8vector3dIfEEtt
 * GameObjectManager::spawnNPC(int, int, glitch::core::vector3d<float>, unsigned short, unsigned short)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69217
 * Address: 0x0029ef9d  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69217
 * Status: analysis listing
 */

0029ef9c <_ZN17GameObjectManager8spawnNPCEiiN6glitch4core8vector3dIfEEtt>:
  29ef9c:	b5f0      	push	{r4, r5, r6, r7, lr}
  29ef9e:	465f      	mov	r7, fp
  29efa0:	4656      	mov	r6, sl
  29efa2:	464d      	mov	r5, r9
  29efa4:	4644      	mov	r4, r8
  29efa6:	b4f0      	push	{r4, r5, r6, r7}
  29efa8:	b085      	sub	sp, #20
  29efaa:	4698      	mov	r8, r3
  29efac:	ab0e      	add	r3, sp, #56
  29efae:	881b      	ldrh	r3, [r3, #0]
  29efb0:	1c06      	adds	r6, r0, #0
  29efb2:	af01      	add	r7, sp, #4
  29efb4:	4699      	mov	r9, r3
  29efb6:	ab0f      	add	r3, sp, #60
  29efb8:	881b      	ldrh	r3, [r3, #0]
  29efba:	4d19      	ldr	r5, [pc, #100]	(29f020 <_ZN17GameObjectManager8spawnNPCEiiN6glitch4core8vector3dIfEEtt+0x84>)
  29efbc:	469b      	mov	fp, r3
  29efbe:	2301      	movs	r3, #1
  29efc0:	425b      	negs	r3, r3
  29efc2:	f7ff ff5b 	bl	29ee7c <_ZN17GameObjectManager8spawnNPCEiii>
  29efc6:	6803      	ldr	r3, [r0, #0]
  29efc8:	1c04      	adds	r4, r0, #0
  29efca:	447d      	add	r5, pc
  29efcc:	6c5b      	ldr	r3, [r3, #68]
  29efce:	4798      	blx	r3
  29efd0:	6823      	ldr	r3, [r4, #0]
  29efd2:	4641      	mov	r1, r8
  29efd4:	1c20      	adds	r0, r4, #0
  29efd6:	6edb      	ldr	r3, [r3, #108]
  29efd8:	4798      	blx	r3
  29efda:	69a3      	ldr	r3, [r4, #24]
  29efdc:	1c38      	adds	r0, r7, #0
  29efde:	1c21      	adds	r1, r4, #0
  29efe0:	469a      	mov	sl, r3
  29efe2:	6823      	ldr	r3, [r4, #0]
  29efe4:	6ddb      	ldr	r3, [r3, #92]
  29efe6:	4798      	blx	r3
  29efe8:	465a      	mov	r2, fp
  29efea:	4650      	mov	r0, sl
  29efec:	4649      	mov	r1, r9
  29efee:	1c3b      	adds	r3, r7, #0
  29eff0:	f010 fd98 	bl	2afb24 <_ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE>
  29eff4:	6823      	ldr	r3, [r4, #0]
  29eff6:	4641      	mov	r1, r8
  29eff8:	1c20      	adds	r0, r4, #0
  29effa:	6edb      	ldr	r3, [r3, #108]
  29effc:	4798      	blx	r3
  29effe:	4b09      	ldr	r3, [pc, #36]	(29f024 <_ZN17GameObjectManager8spawnNPCEiiN6glitch4core8vector3dIfEEtt+0x88>)
  29f000:	1c30      	adds	r0, r6, #0
  29f002:	58ea      	ldr	r2, [r5, r3]
  29f004:	2324      	movs	r3, #36
  29f006:	5ce3      	ldrb	r3, [r4, r3]
  29f008:	56d1      	ldrsb	r1, [r2, r3]
  29f00a:	f7fe fc4d 	bl	29d8a8 <_ZN17GameObjectManager19AddGameObjectOfTypeEi>
  29f00e:	b005      	add	sp, #20
  29f010:	1c20      	adds	r0, r4, #0
  29f012:	bc3c      	pop	{r2, r3, r4, r5}
  29f014:	4690      	mov	r8, r2
  29f016:	4699      	mov	r9, r3
  29f018:	46a2      	mov	sl, r4
  29f01a:	46ab      	mov	fp, r5
  29f01c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29f01e:	46c0      	nop			(mov r8, r8)
  29f020:	003d4bba 	.word	0x003d4bba
  29f024:	000005a4 	.word	0x000005a4
