/* _ZN16SceneNodeManagerD1Ev
 * SceneNodeManager::~SceneNodeManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53927
 * Address: 0x002b3d95  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53927
 * Status: analysis listing
 */

002b3d94 <_ZN16SceneNodeManagerD1Ev>:
  2b3d94:	b510      	push	{r4, lr}
  2b3d96:	1c04      	adds	r4, r0, #0
  2b3d98:	f7ff ffd8 	bl	2b3d4c <_ZN16SceneNodeManager8tearDownEv>
  2b3d9c:	69a0      	ldr	r0, [r4, #24]
  2b3d9e:	2800      	cmp	r0, #0
  2b3da0:	d002      	beq.n	2b3da8 <_ZN16SceneNodeManagerD1Ev+0x14>
  2b3da2:	2100      	movs	r1, #0
  2b3da4:	f7cd fb08 	bl	2813b8 <_Z10CustomFreePvi>
  2b3da8:	6923      	ldr	r3, [r4, #16]
  2b3daa:	2b00      	cmp	r3, #0
  2b3dac:	d008      	beq.n	2b3dc0 <_ZN16SceneNodeManagerD1Ev+0x2c>
  2b3dae:	6861      	ldr	r1, [r4, #4]
  2b3db0:	1c20      	adds	r0, r4, #0
  2b3db2:	f7ff ff93 	bl	2b3cdc <_ZN9stlp_priv8_Rb_treeIiSt4lessIiESt4pairIKiiENS_10_Select1stIS5_EENS_11_MapTraitsTIS5_EESaIS5_EE8_M_eraseEPNS_18_Rb_tree_node_baseE>
  2b3db6:	2300      	movs	r3, #0
  2b3db8:	60a4      	str	r4, [r4, #8]
  2b3dba:	6063      	str	r3, [r4, #4]
  2b3dbc:	60e4      	str	r4, [r4, #12]
  2b3dbe:	6123      	str	r3, [r4, #16]
  2b3dc0:	1c20      	adds	r0, r4, #0
  2b3dc2:	bd10      	pop	{r4, pc}
