/* _ZNK29CustomSceneNodeAnimatorFilter10isFilteredEi
 * CustomSceneNodeAnimatorFilter::isFiltered(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58457
 * Address: 0x002dbfb5  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorFilter
 * Source file candidate: CustomSceneNodeAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58457
 * Status: analysis listing
 */

002dbfb4 <_ZNK29CustomSceneNodeAnimatorFilter10isFilteredEi>:
  2dbfb4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2dbfb6:	7b04      	ldrb	r4, [r0, #12]
  2dbfb8:	4b13      	ldr	r3, [pc, #76]	(2dc008 <_ZNK29CustomSceneNodeAnimatorFilter10isFilteredEi+0x54>)
  2dbfba:	1c02      	adds	r2, r0, #0
  2dbfbc:	2001      	movs	r0, #1
  2dbfbe:	4060      	eors	r0, r4
  2dbfc0:	0600      	lsls	r0, r0, #24
  2dbfc2:	447b      	add	r3, pc
  2dbfc4:	2800      	cmp	r0, #0
  2dbfc6:	d00d      	beq.n	2dbfe4 <_ZNK29CustomSceneNodeAnimatorFilter10isFilteredEi+0x30>
  2dbfc8:	4810      	ldr	r0, [pc, #64]	(2dc00c <_ZNK29CustomSceneNodeAnimatorFilter10isFilteredEi+0x58>)
  2dbfca:	6895      	ldr	r5, [r2, #8]
  2dbfcc:	581e      	ldr	r6, [r3, r0]
  2dbfce:	6850      	ldr	r0, [r2, #4]
  2dbfd0:	0047      	lsls	r7, r0, #1
  2dbfd2:	1838      	adds	r0, r7, r0
  2dbfd4:	0080      	lsls	r0, r0, #2
  2dbfd6:	5980      	ldr	r0, [r0, r6]
  2dbfd8:	008e      	lsls	r6, r1, #2
  2dbfda:	5836      	ldr	r6, [r6, r0]
  2dbfdc:	2001      	movs	r0, #1
  2dbfde:	402e      	ands	r6, r5
  2dbfe0:	42b5      	cmp	r5, r6
  2dbfe2:	d002      	beq.n	2dbfea <_ZNK29CustomSceneNodeAnimatorFilter10isFilteredEi+0x36>
  2dbfe4:	2000      	movs	r0, #0
  2dbfe6:	2c00      	cmp	r4, #0
  2dbfe8:	d100      	bne.n	2dbfec <_ZNK29CustomSceneNodeAnimatorFilter10isFilteredEi+0x38>
  2dbfea:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2dbfec:	4c07      	ldr	r4, [pc, #28]	(2dc00c <_ZNK29CustomSceneNodeAnimatorFilter10isFilteredEi+0x58>)
  2dbfee:	6890      	ldr	r0, [r2, #8]
  2dbff0:	0089      	lsls	r1, r1, #2
  2dbff2:	591c      	ldr	r4, [r3, r4]
  2dbff4:	6853      	ldr	r3, [r2, #4]
  2dbff6:	005a      	lsls	r2, r3, #1
  2dbff8:	18d3      	adds	r3, r2, r3
  2dbffa:	009b      	lsls	r3, r3, #2
  2dbffc:	591b      	ldr	r3, [r3, r4]
  2dbffe:	58cb      	ldr	r3, [r1, r3]
  2dc000:	4398      	bics	r0, r3
  2dc002:	1e43      	subs	r3, r0, #1
  2dc004:	4198      	sbcs	r0, r3
  2dc006:	e7f0      	b.n	2dbfea <_ZNK29CustomSceneNodeAnimatorFilter10isFilteredEi+0x36>
  2dc008:	00397bc2 	.word	0x00397bc2
  2dc00c:	00001ca4 	.word	0x00001ca4
