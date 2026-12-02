/* _ZNK16SceneNodeManager9getPoolIDEPKc
 * SceneNodeManager::getPoolID(char const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54005
 * Address: 0x002b3df5  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54005
 * Status: analysis listing
 */

002b3df4 <_ZNK16SceneNodeManager9getPoolIDEPKc>:
  2b3df4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b3df6:	465f      	mov	r7, fp
  2b3df8:	4656      	mov	r6, sl
  2b3dfa:	464d      	mov	r5, r9
  2b3dfc:	4644      	mov	r4, r8
  2b3dfe:	b4f0      	push	{r4, r5, r6, r7}
  2b3e00:	4d2a      	ldr	r5, [pc, #168]	(2b3eac <_ZNK16SceneNodeManager9getPoolIDEPKc+0xb8>)
  2b3e02:	4a2b      	ldr	r2, [pc, #172]	(2b3eb0 <_ZNK16SceneNodeManager9getPoolIDEPKc+0xbc>)
  2b3e04:	b08f      	sub	sp, #60
  2b3e06:	447d      	add	r5, pc
  2b3e08:	58ab      	ldr	r3, [r5, r2]
  2b3e0a:	4682      	mov	sl, r0
  2b3e0c:	1c0e      	adds	r6, r1, #0
  2b3e0e:	681b      	ldr	r3, [r3, #0]
  2b3e10:	4691      	mov	r9, r2
  2b3e12:	930d      	str	r3, [sp, #52]
  2b3e14:	f7ce faf8 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b3e18:	4b26      	ldr	r3, [pc, #152]	(2b3eb4 <_ZNK16SceneNodeManager9getPoolIDEPKc+0xc0>)
  2b3e1a:	58c3      	ldr	r3, [r0, r3]
  2b3e1c:	6b5c      	ldr	r4, [r3, #52]
  2b3e1e:	2c00      	cmp	r4, #0
  2b3e20:	d002      	beq.n	2b3e28 <_ZNK16SceneNodeManager9getPoolIDEPKc+0x34>
  2b3e22:	6863      	ldr	r3, [r4, #4]
  2b3e24:	3301      	adds	r3, #1
  2b3e26:	6063      	str	r3, [r4, #4]
  2b3e28:	6823      	ldr	r3, [r4, #0]
  2b3e2a:	af07      	add	r7, sp, #28
  2b3e2c:	1c31      	adds	r1, r6, #0
  2b3e2e:	6b5b      	ldr	r3, [r3, #52]
  2b3e30:	ae01      	add	r6, sp, #4
  2b3e32:	466a      	mov	r2, sp
  2b3e34:	1c38      	adds	r0, r7, #0
  2b3e36:	4698      	mov	r8, r3
  2b3e38:	f7d4 fe3e 	bl	288ab8 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEEC1EPKcRKS6_>
  2b3e3c:	1c21      	adds	r1, r4, #0
  2b3e3e:	1c30      	adds	r0, r6, #0
  2b3e40:	1c3a      	adds	r2, r7, #0
  2b3e42:	47c0      	blx	r8
  2b3e44:	ab05      	add	r3, sp, #20
  2b3e46:	4698      	mov	r8, r3
  2b3e48:	6973      	ldr	r3, [r6, #20]
  2b3e4a:	1c31      	adds	r1, r6, #0
  2b3e4c:	4543      	cmp	r3, r8
  2b3e4e:	d000      	beq.n	2b3e52 <_ZNK16SceneNodeManager9getPoolIDEPKc+0x5e>
  2b3e50:	9901      	ldr	r1, [sp, #4]
  2b3e52:	4650      	mov	r0, sl
  2b3e54:	f7ff fcde 	bl	2b3814 <_ZNK16SceneNodeManager3crcEPKc>
  2b3e58:	6973      	ldr	r3, [r6, #20]
  2b3e5a:	4683      	mov	fp, r0
  2b3e5c:	4543      	cmp	r3, r8
  2b3e5e:	d004      	beq.n	2b3e6a <_ZNK16SceneNodeManager9getPoolIDEPKc+0x76>
  2b3e60:	9801      	ldr	r0, [sp, #4]
  2b3e62:	2800      	cmp	r0, #0
  2b3e64:	d001      	beq.n	2b3e6a <_ZNK16SceneNodeManager9getPoolIDEPKc+0x76>
  2b3e66:	f7cd faf5 	bl	281454 <_Z10GlitchFreePv>
  2b3e6a:	697a      	ldr	r2, [r7, #20]
  2b3e6c:	ab0b      	add	r3, sp, #44
  2b3e6e:	429a      	cmp	r2, r3
  2b3e70:	d004      	beq.n	2b3e7c <_ZNK16SceneNodeManager9getPoolIDEPKc+0x88>
  2b3e72:	9807      	ldr	r0, [sp, #28]
  2b3e74:	2800      	cmp	r0, #0
  2b3e76:	d001      	beq.n	2b3e7c <_ZNK16SceneNodeManager9getPoolIDEPKc+0x88>
  2b3e78:	f7cd faec 	bl	281454 <_Z10GlitchFreePv>
  2b3e7c:	4659      	mov	r1, fp
  2b3e7e:	4650      	mov	r0, sl
  2b3e80:	f7ff faaa 	bl	2b33d8 <_ZNK16SceneNodeManager9getPoolIDEi>
  2b3e84:	1c06      	adds	r6, r0, #0
  2b3e86:	1c20      	adds	r0, r4, #0
  2b3e88:	f7ce f930 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2b3e8c:	464a      	mov	r2, r9
  2b3e8e:	58ab      	ldr	r3, [r5, r2]
  2b3e90:	9a0d      	ldr	r2, [sp, #52]
  2b3e92:	1c30      	adds	r0, r6, #0
  2b3e94:	681b      	ldr	r3, [r3, #0]
  2b3e96:	429a      	cmp	r2, r3
  2b3e98:	d106      	bne.n	2b3ea8 <_ZNK16SceneNodeManager9getPoolIDEPKc+0xb4>
  2b3e9a:	b00f      	add	sp, #60
  2b3e9c:	bc3c      	pop	{r2, r3, r4, r5}
  2b3e9e:	4690      	mov	r8, r2
  2b3ea0:	4699      	mov	r9, r3
  2b3ea2:	46a2      	mov	sl, r4
  2b3ea4:	46ab      	mov	fp, r5
  2b3ea6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b3ea8:	f7ca ecd2 	blx	27e850 <_stack+0x1fe850>
  2b3eac:	003bfd7e 	.word	0x003bfd7e
  2b3eb0:	00002ec8 	.word	0x00002ec8
  2b3eb4:	000179bc 	.word	0x000179bc
