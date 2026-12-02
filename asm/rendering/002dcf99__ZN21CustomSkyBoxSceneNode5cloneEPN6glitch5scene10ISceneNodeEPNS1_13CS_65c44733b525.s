/* _ZN21CustomSkyBoxSceneNode5cloneEPN6glitch5scene10ISceneNodeEPNS1_13CSceneManagerE
 * CustomSkyBoxSceneNode::clone(glitch::scene::ISceneNode*, glitch::scene::CSceneManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63520
 * Address: 0x002dcf99  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63520
 * Status: analysis listing
 */

002dcf98 <_ZN21CustomSkyBoxSceneNode5cloneEPN6glitch5scene10ISceneNodeEPNS1_13CSceneManagerE>:
  2dcf98:	b510      	push	{r4, lr}
  2dcf9a:	1c04      	adds	r4, r0, #0
  2dcf9c:	b082      	sub	sp, #8
  2dcf9e:	2000      	movs	r0, #0
  2dcfa0:	1c21      	adds	r1, r4, #0
  2dcfa2:	f10d f893 	bl	3ea0cc <_ZN6glitch5scene10ISceneNode12cloneMembersEPS1_>
  2dcfa6:	4b16      	ldr	r3, [pc, #88]	(2dd000 <_ZN21CustomSkyBoxSceneNode5cloneEPN6glitch5scene10ISceneNodeEPNS1_13CSceneManagerE+0x68>)
  2dcfa8:	2200      	movs	r2, #0
  2dcfaa:	58e3      	ldr	r3, [r4, r3]
  2dcfac:	9301      	str	r3, [sp, #4]
  2dcfae:	2b00      	cmp	r3, #0
  2dcfb0:	d003      	beq.n	2dcfba <_ZN21CustomSkyBoxSceneNode5cloneEPN6glitch5scene10ISceneNodeEPNS1_13CSceneManagerE+0x22>
  2dcfb2:	681a      	ldr	r2, [r3, #0]
  2dcfb4:	3201      	adds	r2, #1
  2dcfb6:	601a      	str	r2, [r3, #0]
  2dcfb8:	9a01      	ldr	r2, [sp, #4]
  2dcfba:	4b11      	ldr	r3, [pc, #68]	(2dd000 <_ZN21CustomSkyBoxSceneNode5cloneEPN6glitch5scene10ISceneNodeEPNS1_13CSceneManagerE+0x68>)
  2dcfbc:	a801      	add	r0, sp, #4
  2dcfbe:	6819      	ldr	r1, [r3, #0]
  2dcfc0:	9101      	str	r1, [sp, #4]
  2dcfc2:	601a      	str	r2, [r3, #0]
  2dcfc4:	f7a6 fdfe 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2dcfc8:	23ab      	movs	r3, #171
  2dcfca:	00db      	lsls	r3, r3, #3
  2dcfcc:	58e3      	ldr	r3, [r4, r3]
  2dcfce:	2200      	movs	r2, #0
  2dcfd0:	9300      	str	r3, [sp, #0]
  2dcfd2:	2b00      	cmp	r3, #0
  2dcfd4:	d003      	beq.n	2dcfde <_ZN21CustomSkyBoxSceneNode5cloneEPN6glitch5scene10ISceneNodeEPNS1_13CSceneManagerE+0x46>
  2dcfd6:	681a      	ldr	r2, [r3, #0]
  2dcfd8:	3201      	adds	r2, #1
  2dcfda:	601a      	str	r2, [r3, #0]
  2dcfdc:	9a00      	ldr	r2, [sp, #0]
  2dcfde:	23ab      	movs	r3, #171
  2dcfe0:	00db      	lsls	r3, r3, #3
  2dcfe2:	6819      	ldr	r1, [r3, #0]
  2dcfe4:	4668      	mov	r0, sp
  2dcfe6:	9100      	str	r1, [sp, #0]
  2dcfe8:	601a      	str	r2, [r3, #0]
  2dcfea:	f7a6 fdeb 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2dcfee:	2300      	movs	r3, #0
  2dcff0:	681b      	ldr	r3, [r3, #0]
  2dcff2:	3b0c      	subs	r3, #12
  2dcff4:	6818      	ldr	r0, [r3, #0]
  2dcff6:	f7a5 f879 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2dcffa:	b002      	add	sp, #8
  2dcffc:	2000      	movs	r0, #0
  2dcffe:	bd10      	pop	{r4, pc}
  2dd000:	0000055c 	.word	0x0000055c
