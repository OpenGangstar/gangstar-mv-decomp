/* _ZN16SceneNodeManagerD2Ev
 * SceneNodeManager::~SceneNodeManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51795
 * Address: 0x002b3dc5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51795
 * Status: analysis listing
 */

002b3dc4 <_ZN16SceneNodeManagerD2Ev>:
  2b3dc4:	b510      	push	{r4, lr}
  2b3dc6:	1c04      	adds	r4, r0, #0
  2b3dc8:	f7ff ffc0 	bl	2b3d4c <_ZN16SceneNodeManager8tearDownEv>
  2b3dcc:	69a0      	ldr	r0, [r4, #24]
  2b3dce:	2800      	cmp	r0, #0
  2b3dd0:	d002      	beq.n	2b3dd8 <_ZN16SceneNodeManagerD2Ev+0x14>
  2b3dd2:	2100      	movs	r1, #0
  2b3dd4:	f7cd faf0 	bl	2813b8 <_Z10CustomFreePvi>
  2b3dd8:	6923      	ldr	r3, [r4, #16]
  2b3dda:	2b00      	cmp	r3, #0
  2b3ddc:	d008      	beq.n	2b3df0 <_ZN16SceneNodeManagerD2Ev+0x2c>
  2b3dde:	6861      	ldr	r1, [r4, #4]
  2b3de0:	1c20      	adds	r0, r4, #0
  2b3de2:	f7ff ff7b 	bl	2b3cdc <_ZN9stlp_priv8_Rb_treeIiSt4lessIiESt4pairIKiiENS_10_Select1stIS5_EENS_11_MapTraitsTIS5_EESaIS5_EE8_M_eraseEPNS_18_Rb_tree_node_baseE>
  2b3de6:	2300      	movs	r3, #0
  2b3de8:	60a4      	str	r4, [r4, #8]
  2b3dea:	6063      	str	r3, [r4, #4]
  2b3dec:	60e4      	str	r4, [r4, #12]
  2b3dee:	6123      	str	r3, [r4, #16]
  2b3df0:	1c20      	adds	r0, r4, #0
  2b3df2:	bd10      	pop	{r4, pc}
