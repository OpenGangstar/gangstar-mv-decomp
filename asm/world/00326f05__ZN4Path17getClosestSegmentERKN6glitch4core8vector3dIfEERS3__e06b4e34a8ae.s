/* _ZN4Path17getClosestSegmentERKN6glitch4core8vector3dIfEERS3_
 * Path::getClosestSegment(glitch::core::vector3d<float> const&, glitch::core::vector3d<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60466
 * Address: 0x00326f05  Size: 0x138
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: Path.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60466
 * Status: analysis listing
 */

00326f04 <_ZN4Path17getClosestSegmentERKN6glitch4core8vector3dIfEERS3_>:
  326f04:	b5f0      	push	{r4, r5, r6, r7, lr}
  326f06:	465f      	mov	r7, fp
  326f08:	4656      	mov	r6, sl
  326f0a:	464d      	mov	r5, r9
  326f0c:	4644      	mov	r4, r8
  326f0e:	b4f0      	push	{r4, r5, r6, r7}
  326f10:	b091      	sub	sp, #68
  326f12:	9304      	str	r3, [sp, #16]
  326f14:	6e8b      	ldr	r3, [r1, #104]
  326f16:	1c0e      	adds	r6, r1, #0
  326f18:	1c17      	adds	r7, r2, #0
  326f1a:	6819      	ldr	r1, [r3, #0]
  326f1c:	1c1a      	adds	r2, r3, #0
  326f1e:	320c      	adds	r2, #12
  326f20:	6001      	str	r1, [r0, #0]
  326f22:	6859      	ldr	r1, [r3, #4]
  326f24:	4682      	mov	sl, r0
  326f26:	ac07      	add	r4, sp, #28
  326f28:	6041      	str	r1, [r0, #4]
  326f2a:	6899      	ldr	r1, [r3, #8]
  326f2c:	68db      	ldr	r3, [r3, #12]
  326f2e:	ad0d      	add	r5, sp, #52
  326f30:	6081      	str	r1, [r0, #8]
  326f32:	60c3      	str	r3, [r0, #12]
  326f34:	6853      	ldr	r3, [r2, #4]
  326f36:	2100      	movs	r1, #0
  326f38:	4688      	mov	r8, r1
  326f3a:	6103      	str	r3, [r0, #16]
  326f3c:	6893      	ldr	r3, [r2, #8]
  326f3e:	4689      	mov	r9, r1
  326f40:	6143      	str	r3, [r0, #20]
  326f42:	6eb3      	ldr	r3, [r6, #104]
  326f44:	9804      	ldr	r0, [sp, #16]
  326f46:	681a      	ldr	r2, [r3, #0]
  326f48:	6002      	str	r2, [r0, #0]
  326f4a:	685a      	ldr	r2, [r3, #4]
  326f4c:	689b      	ldr	r3, [r3, #8]
  326f4e:	6042      	str	r2, [r0, #4]
  326f50:	4a38      	ldr	r2, [pc, #224]	(327034 <_ZN4Path17getClosestSegmentERKN6glitch4core8vector3dIfEERS3_+0x130>)
  326f52:	6083      	str	r3, [r0, #8]
  326f54:	9205      	str	r2, [sp, #20]
  326f56:	6eb3      	ldr	r3, [r6, #104]
  326f58:	6ef2      	ldr	r2, [r6, #108]
  326f5a:	4837      	ldr	r0, [pc, #220]	(327038 <_ZN4Path17getClosestSegmentERKN6glitch4core8vector3dIfEERS3_+0x134>)
  326f5c:	1ad2      	subs	r2, r2, r3
  326f5e:	1092      	asrs	r2, r2, #2
  326f60:	4342      	muls	r2, r0
  326f62:	3a01      	subs	r2, #1
  326f64:	4591      	cmp	r9, r2
  326f66:	d25c      	bcs.n	327022 <_ZN4Path17getClosestSegmentERKN6glitch4core8vector3dIfEERS3_+0x11e>
  326f68:	4640      	mov	r0, r8
  326f6a:	181a      	adds	r2, r3, r0
  326f6c:	2101      	movs	r1, #1
  326f6e:	4489      	add	r9, r1
  326f70:	6811      	ldr	r1, [r2, #0]
  326f72:	200c      	movs	r0, #12
  326f74:	4480      	add	r8, r0
  326f76:	6021      	str	r1, [r4, #0]
  326f78:	6851      	ldr	r1, [r2, #4]
  326f7a:	6892      	ldr	r2, [r2, #8]
  326f7c:	4443      	add	r3, r8
  326f7e:	6061      	str	r1, [r4, #4]
  326f80:	60a2      	str	r2, [r4, #8]
  326f82:	681a      	ldr	r2, [r3, #0]
  326f84:	1c28      	adds	r0, r5, #0
  326f86:	1c21      	adds	r1, r4, #0
  326f88:	60e2      	str	r2, [r4, #12]
  326f8a:	685a      	ldr	r2, [r3, #4]
  326f8c:	689b      	ldr	r3, [r3, #8]
  326f8e:	6122      	str	r2, [r4, #16]
  326f90:	1c3a      	adds	r2, r7, #0
  326f92:	6163      	str	r3, [r4, #20]
  326f94:	f775 fb50 	bl	29c638 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE>
  326f98:	6829      	ldr	r1, [r5, #0]
  326f9a:	9103      	str	r1, [sp, #12]
  326f9c:	1c08      	adds	r0, r1, #0
  326f9e:	6839      	ldr	r1, [r7, #0]
  326fa0:	f757 ec80 	blx	27e8a4 <_stack+0x1fe8a4>
  326fa4:	6879      	ldr	r1, [r7, #4]
  326fa6:	4683      	mov	fp, r0
  326fa8:	6868      	ldr	r0, [r5, #4]
  326faa:	f757 ec7c 	blx	27e8a4 <_stack+0x1fe8a4>
  326fae:	9001      	str	r0, [sp, #4]
  326fb0:	68b9      	ldr	r1, [r7, #8]
  326fb2:	68a8      	ldr	r0, [r5, #8]
  326fb4:	f757 ec76 	blx	27e8a4 <_stack+0x1fe8a4>
  326fb8:	4659      	mov	r1, fp
  326fba:	9002      	str	r0, [sp, #8]
  326fbc:	4658      	mov	r0, fp
  326fbe:	f758 e8e6 	blx	27f18c <_stack+0x1ff18c>
  326fc2:	4683      	mov	fp, r0
  326fc4:	9801      	ldr	r0, [sp, #4]
  326fc6:	1c01      	adds	r1, r0, #0
  326fc8:	f758 e8e0 	blx	27f18c <_stack+0x1ff18c>
  326fcc:	1c01      	adds	r1, r0, #0
  326fce:	4658      	mov	r0, fp
  326fd0:	f758 e804 	blx	27efdc <_stack+0x1fefdc>
  326fd4:	4683      	mov	fp, r0
  326fd6:	9802      	ldr	r0, [sp, #8]
  326fd8:	1c01      	adds	r1, r0, #0
  326fda:	f758 e8d8 	blx	27f18c <_stack+0x1ff18c>
  326fde:	1c01      	adds	r1, r0, #0
  326fe0:	4658      	mov	r0, fp
  326fe2:	f757 effc 	blx	27efdc <_stack+0x1fefdc>
  326fe6:	4683      	mov	fp, r0
  326fe8:	4659      	mov	r1, fp
  326fea:	9805      	ldr	r0, [sp, #20]
  326fec:	f757 ec24 	blx	27e838 <_stack+0x1fe838>
  326ff0:	2800      	cmp	r0, #0
  326ff2:	d0b0      	beq.n	326f56 <_ZN4Path17getClosestSegmentERKN6glitch4core8vector3dIfEERS3_+0x52>
  326ff4:	9b03      	ldr	r3, [sp, #12]
  326ff6:	9a04      	ldr	r2, [sp, #16]
  326ff8:	4650      	mov	r0, sl
  326ffa:	6013      	str	r3, [r2, #0]
  326ffc:	686b      	ldr	r3, [r5, #4]
  326ffe:	6053      	str	r3, [r2, #4]
  327000:	68ab      	ldr	r3, [r5, #8]
  327002:	6093      	str	r3, [r2, #8]
  327004:	6823      	ldr	r3, [r4, #0]
  327006:	465a      	mov	r2, fp
  327008:	6003      	str	r3, [r0, #0]
  32700a:	6863      	ldr	r3, [r4, #4]
  32700c:	6043      	str	r3, [r0, #4]
  32700e:	68a3      	ldr	r3, [r4, #8]
  327010:	6083      	str	r3, [r0, #8]
  327012:	68e3      	ldr	r3, [r4, #12]
  327014:	60c3      	str	r3, [r0, #12]
  327016:	6923      	ldr	r3, [r4, #16]
  327018:	6103      	str	r3, [r0, #16]
  32701a:	6963      	ldr	r3, [r4, #20]
  32701c:	6143      	str	r3, [r0, #20]
  32701e:	9205      	str	r2, [sp, #20]
  327020:	e799      	b.n	326f56 <_ZN4Path17getClosestSegmentERKN6glitch4core8vector3dIfEERS3_+0x52>
  327022:	b011      	add	sp, #68
  327024:	4650      	mov	r0, sl
  327026:	bc3c      	pop	{r2, r3, r4, r5}
  327028:	4690      	mov	r8, r2
  32702a:	4699      	mov	r9, r3
  32702c:	46a2      	mov	sl, r4
  32702e:	46ab      	mov	fp, r5
  327030:	bdf0      	pop	{r4, r5, r6, r7, pc}
  327032:	46c0      	nop			(mov r8, r8)
  327034:	7f7fffff 	.word	0x7f7fffff
  327038:	aaaaaaab 	.word	0xaaaaaaab
