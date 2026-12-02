/* _ZN23CappingCollisionManager10removePairEP7b2ShapeS1_
 * CappingCollisionManager::removePair(b2Shape*, b2Shape*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47056
 * Address: 0x002a5eb1  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CappingCollisionManager; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47056
 * Status: analysis listing
 */

002a5eb0 <_ZN23CappingCollisionManager10removePairEP7b2ShapeS1_>:
  2a5eb0:	b530      	push	{r4, r5, lr}
  2a5eb2:	b083      	sub	sp, #12
  2a5eb4:	1c05      	adds	r5, r0, #0
  2a5eb6:	9100      	str	r1, [sp, #0]
  2a5eb8:	9201      	str	r2, [sp, #4]
  2a5eba:	f7fd f8c7 	bl	2a304c <_ZN23CappingCollisionManager9pairExistEP7b2ShapeS1_>
  2a5ebe:	2800      	cmp	r0, #0
  2a5ec0:	d103      	bne.n	2a5eca <_ZN23CappingCollisionManager10removePairEP7b2ShapeS1_+0x1a>
  2a5ec2:	1c28      	adds	r0, r5, #0
  2a5ec4:	4669      	mov	r1, sp
  2a5ec6:	f7ff ffc5 	bl	2a5e54 <_ZN9stlp_priv8_Rb_treeISt4pairIP7b2ShapeS3_ESt4lessIS4_ES1_IKS4_S4_ENS_10_Select1stIS8_EENS_11_MapTraitsTIS8_EESaIS8_EE12erase_uniqueERS7_>
  2a5eca:	b003      	add	sp, #12
  2a5ecc:	bd30      	pop	{r4, r5, pc}
