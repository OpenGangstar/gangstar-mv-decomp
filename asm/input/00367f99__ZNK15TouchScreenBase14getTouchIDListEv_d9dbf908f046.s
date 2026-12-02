/* _ZNK15TouchScreenBase14getTouchIDListEv
 * TouchScreenBase::getTouchIDList() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69926
 * Address: 0x00367f99  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69926
 * Status: analysis listing
 */

00367f98 <_ZNK15TouchScreenBase14getTouchIDListEv>:
  367f98:	b570      	push	{r4, r5, r6, lr}
  367f9a:	1c06      	adds	r6, r0, #0
  367f9c:	1c0d      	adds	r5, r1, #0
  367f9e:	6030      	str	r0, [r6, #0]
  367fa0:	6070      	str	r0, [r6, #4]
  367fa2:	3534      	adds	r5, #52
  367fa4:	2400      	movs	r4, #0
  367fa6:	e003      	b.n	367fb0 <_ZNK15TouchScreenBase14getTouchIDListEv+0x18>
  367fa8:	3401      	adds	r4, #1
  367faa:	3538      	adds	r5, #56
  367fac:	2c08      	cmp	r4, #8
  367fae:	d00f      	beq.n	367fd0 <_ZNK15TouchScreenBase14getTouchIDListEv+0x38>
  367fb0:	782b      	ldrb	r3, [r5, #0]
  367fb2:	2b00      	cmp	r3, #0
  367fb4:	d0f8      	beq.n	367fa8 <_ZNK15TouchScreenBase14getTouchIDListEv+0x10>
  367fb6:	200c      	movs	r0, #12
  367fb8:	f719 fb76 	bl	2816a8 <_Z11CustomAllocj>
  367fbc:	6084      	str	r4, [r0, #8]
  367fbe:	6873      	ldr	r3, [r6, #4]
  367fc0:	3401      	adds	r4, #1
  367fc2:	6006      	str	r6, [r0, #0]
  367fc4:	6043      	str	r3, [r0, #4]
  367fc6:	6018      	str	r0, [r3, #0]
  367fc8:	6070      	str	r0, [r6, #4]
  367fca:	3538      	adds	r5, #56
  367fcc:	2c08      	cmp	r4, #8
  367fce:	d1ef      	bne.n	367fb0 <_ZNK15TouchScreenBase14getTouchIDListEv+0x18>
  367fd0:	1c30      	adds	r0, r6, #0
  367fd2:	2100      	movs	r1, #0
  367fd4:	f7ff fe22 	bl	367c1c <_ZN9stlp_priv7_S_sortIl13GameAllocatorIlESt4lessIlEEEvRSt4listIT_T0_ET1_>
  367fd8:	1c30      	adds	r0, r6, #0
  367fda:	bd70      	pop	{r4, r5, r6, pc}
