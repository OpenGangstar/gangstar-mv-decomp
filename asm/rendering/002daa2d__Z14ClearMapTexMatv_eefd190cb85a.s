/* _Z14ClearMapTexMatv
 * ClearMapTexMat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70687
 * Address: 0x002daa2d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ClearMapTexMat
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70687
 * Status: analysis listing
 */

002daa2c <_Z14ClearMapTexMatv>:
  2daa2c:	b510      	push	{r4, lr}
  2daa2e:	4b08      	ldr	r3, [pc, #32]	(2daa50 <_Z14ClearMapTexMatv+0x24>)
  2daa30:	4a08      	ldr	r2, [pc, #32]	(2daa54 <_Z14ClearMapTexMatv+0x28>)
  2daa32:	447b      	add	r3, pc
  2daa34:	589c      	ldr	r4, [r3, r2]
  2daa36:	6923      	ldr	r3, [r4, #16]
  2daa38:	2b00      	cmp	r3, #0
  2daa3a:	d008      	beq.n	2daa4e <_Z14ClearMapTexMatv+0x22>
  2daa3c:	6861      	ldr	r1, [r4, #4]
  2daa3e:	1c20      	adds	r0, r4, #0
  2daa40:	f7ff ffd0 	bl	2da9e4 <_ZN9stlp_priv8_Rb_treeISbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS3_6memory13E_MEMORY_HINTE0EEEESt4lessIS9_ESt4pairIKS9_N5boost13intrusive_ptrINS3_5video9CMaterialEEEENS_10_Select1stISJ_EENS_11_MapTraitsTISJ_EESaISJ_EE8_M_eraseEPNS_18_Rb_tree_node_baseE>
  2daa44:	2300      	movs	r3, #0
  2daa46:	60a4      	str	r4, [r4, #8]
  2daa48:	6063      	str	r3, [r4, #4]
  2daa4a:	60e4      	str	r4, [r4, #12]
  2daa4c:	6123      	str	r3, [r4, #16]
  2daa4e:	bd10      	pop	{r4, pc}
  2daa50:	00399152 	.word	0x00399152
  2daa54:	00001bb8 	.word	0x00001bb8
