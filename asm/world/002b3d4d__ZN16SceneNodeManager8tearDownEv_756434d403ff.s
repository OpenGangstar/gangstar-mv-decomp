/* _ZN16SceneNodeManager8tearDownEv
 * SceneNodeManager::tearDown()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70982
 * Address: 0x002b3d4d  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70982
 * Status: analysis listing
 */

002b3d4c <_ZN16SceneNodeManager8tearDownEv>:
  2b3d4c:	b570      	push	{r4, r5, r6, lr}
  2b3d4e:	6984      	ldr	r4, [r0, #24]
  2b3d50:	69c3      	ldr	r3, [r0, #28]
  2b3d52:	1c06      	adds	r6, r0, #0
  2b3d54:	429c      	cmp	r4, r3
  2b3d56:	d010      	beq.n	2b3d7a <_ZN16SceneNodeManager8tearDownEv+0x2e>
  2b3d58:	6825      	ldr	r5, [r4, #0]
  2b3d5a:	2d00      	cmp	r5, #0
  2b3d5c:	d006      	beq.n	2b3d6c <_ZN16SceneNodeManager8tearDownEv+0x20>
  2b3d5e:	1c28      	adds	r0, r5, #0
  2b3d60:	f7ff ffcc 	bl	2b3cfc <_ZN4PoolD1Ev>
  2b3d64:	1c28      	adds	r0, r5, #0
  2b3d66:	f7cd fb5d 	bl	281424 <_ZdlPv>
  2b3d6a:	69f3      	ldr	r3, [r6, #28]
  2b3d6c:	3404      	adds	r4, #4
  2b3d6e:	429c      	cmp	r4, r3
  2b3d70:	d1f2      	bne.n	2b3d58 <_ZN16SceneNodeManager8tearDownEv+0xc>
  2b3d72:	69b3      	ldr	r3, [r6, #24]
  2b3d74:	429c      	cmp	r4, r3
  2b3d76:	d000      	beq.n	2b3d7a <_ZN16SceneNodeManager8tearDownEv+0x2e>
  2b3d78:	61f3      	str	r3, [r6, #28]
  2b3d7a:	6933      	ldr	r3, [r6, #16]
  2b3d7c:	2b00      	cmp	r3, #0
  2b3d7e:	d008      	beq.n	2b3d92 <_ZN16SceneNodeManager8tearDownEv+0x46>
  2b3d80:	6871      	ldr	r1, [r6, #4]
  2b3d82:	1c30      	adds	r0, r6, #0
  2b3d84:	f7ff ffaa 	bl	2b3cdc <_ZN9stlp_priv8_Rb_treeIiSt4lessIiESt4pairIKiiENS_10_Select1stIS5_EENS_11_MapTraitsTIS5_EESaIS5_EE8_M_eraseEPNS_18_Rb_tree_node_baseE>
  2b3d88:	2300      	movs	r3, #0
  2b3d8a:	60b6      	str	r6, [r6, #8]
  2b3d8c:	6073      	str	r3, [r6, #4]
  2b3d8e:	60f6      	str	r6, [r6, #12]
  2b3d90:	6133      	str	r3, [r6, #16]
  2b3d92:	bd70      	pop	{r4, r5, r6, pc}
