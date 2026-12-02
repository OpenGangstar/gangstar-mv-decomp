/* _ZN5Metro10turnTowardEN6glitch4core8vector3dIfEEf
 * Metro::turnToward(glitch::core::vector3d<float>, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64560
 * Address: 0x00324e51  Size: 0x1b4
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Metro
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64560
 * Status: analysis listing
 */

00324e50 <_ZN5Metro10turnTowardEN6glitch4core8vector3dIfEEf>:
  324e50:	b5f0      	push	{r4, r5, r6, r7, lr}
  324e52:	4657      	mov	r7, sl
  324e54:	464e      	mov	r6, r9
  324e56:	4645      	mov	r5, r8
  324e58:	b4e0      	push	{r5, r6, r7}
  324e5a:	6803      	ldr	r3, [r0, #0]
  324e5c:	b096      	sub	sp, #88
  324e5e:	ad13      	add	r5, sp, #76
  324e60:	1c04      	adds	r4, r0, #0
  324e62:	6e5b      	ldr	r3, [r3, #100]
  324e64:	1c0f      	adds	r7, r1, #0
  324e66:	1c28      	adds	r0, r5, #0
  324e68:	1c21      	adds	r1, r4, #0
  324e6a:	4690      	mov	r8, r2
  324e6c:	4798      	blx	r3
  324e6e:	6839      	ldr	r1, [r7, #0]
  324e70:	9813      	ldr	r0, [sp, #76]
  324e72:	f75a e98c 	blx	27f18c <_stack+0x1ff18c>
  324e76:	6879      	ldr	r1, [r7, #4]
  324e78:	1c06      	adds	r6, r0, #0
  324e7a:	6868      	ldr	r0, [r5, #4]
  324e7c:	f75a e986 	blx	27f18c <_stack+0x1ff18c>
  324e80:	1c01      	adds	r1, r0, #0
  324e82:	1c30      	adds	r0, r6, #0
  324e84:	f75a e8aa 	blx	27efdc <_stack+0x1fefdc>
  324e88:	68b9      	ldr	r1, [r7, #8]
  324e8a:	1c06      	adds	r6, r0, #0
  324e8c:	68a8      	ldr	r0, [r5, #8]
  324e8e:	f75a e97e 	blx	27f18c <_stack+0x1ff18c>
  324e92:	1c01      	adds	r1, r0, #0
  324e94:	1c30      	adds	r0, r6, #0
  324e96:	f75a e8a2 	blx	27efdc <_stack+0x1fefdc>
  324e9a:	2100      	movs	r1, #0
  324e9c:	f759 eccc 	blx	27e838 <_stack+0x1fe838>
  324ea0:	2800      	cmp	r0, #0
  324ea2:	d000      	beq.n	324ea6 <_ZN5Metro10turnTowardEN6glitch4core8vector3dIfEEf+0x56>
  324ea4:	e09d      	b.n	324fe2 <_ZN5Metro10turnTowardEN6glitch4core8vector3dIfEEf+0x192>
  324ea6:	4e54      	ldr	r6, [pc, #336]	(324ff8 <_ZN5Metro10turnTowardEN6glitch4core8vector3dIfEEf+0x1a8>)
  324ea8:	6925      	ldr	r5, [r4, #16]
  324eaa:	229c      	movs	r2, #156
  324eac:	682b      	ldr	r3, [r5, #0]
  324eae:	1c28      	adds	r0, r5, #0
  324eb0:	589a      	ldr	r2, [r3, r2]
  324eb2:	4691      	mov	r9, r2
  324eb4:	2298      	movs	r2, #152
  324eb6:	589b      	ldr	r3, [r3, r2]
  324eb8:	4798      	blx	r3
  324eba:	4641      	mov	r1, r8
  324ebc:	4682      	mov	sl, r0
  324ebe:	1c30      	adds	r0, r6, #0
  324ec0:	f75a e964 	blx	27f18c <_stack+0x1ff18c>
  324ec4:	494d      	ldr	r1, [pc, #308]	(324ffc <_ZN5Metro10turnTowardEN6glitch4core8vector3dIfEEf+0x1ac>)
  324ec6:	f75a e962 	blx	27f18c <_stack+0x1ff18c>
  324eca:	f759 ef08 	blx	27ecdc <_stack+0x1fecdc>
  324ece:	4b47      	ldr	r3, [pc, #284]	(324fec <_ZN5Metro10turnTowardEN6glitch4core8vector3dIfEEf+0x19c>)
  324ed0:	4a45      	ldr	r2, [pc, #276]	(324fe8 <_ZN5Metro10turnTowardEN6glitch4core8vector3dIfEEf+0x198>)
  324ed2:	f759 efee 	blx	27eeb0 <_stack+0x1feeb0>
  324ed6:	9000      	str	r0, [sp, #0]
  324ed8:	9101      	str	r1, [sp, #4]
  324eda:	f759 eb82 	blx	27e5e0 <_stack+0x1fe5e0>
  324ede:	9006      	str	r0, [sp, #24]
  324ee0:	9107      	str	r1, [sp, #28]
  324ee2:	9800      	ldr	r0, [sp, #0]
  324ee4:	9901      	ldr	r1, [sp, #4]
  324ee6:	f759 ebf4 	blx	27e6d0 <_stack+0x1fe6d0>
  324eea:	4a41      	ldr	r2, [pc, #260]	(324ff0 <_ZN5Metro10turnTowardEN6glitch4core8vector3dIfEEf+0x1a0>)
  324eec:	4b41      	ldr	r3, [pc, #260]	(324ff4 <_ZN5Metro10turnTowardEN6glitch4core8vector3dIfEEf+0x1a4>)
  324eee:	9004      	str	r0, [sp, #16]
  324ef0:	9105      	str	r1, [sp, #20]
  324ef2:	f759 efde 	blx	27eeb0 <_stack+0x1feeb0>
  324ef6:	4a3e      	ldr	r2, [pc, #248]	(324ff0 <_ZN5Metro10turnTowardEN6glitch4core8vector3dIfEEf+0x1a0>)
  324ef8:	4b3e      	ldr	r3, [pc, #248]	(324ff4 <_ZN5Metro10turnTowardEN6glitch4core8vector3dIfEEf+0x1a4>)
  324efa:	9000      	str	r0, [sp, #0]
  324efc:	9101      	str	r1, [sp, #4]
  324efe:	9806      	ldr	r0, [sp, #24]
  324f00:	9907      	ldr	r1, [sp, #28]
  324f02:	f759 efd6 	blx	27eeb0 <_stack+0x1feeb0>
  324f06:	ab0c      	add	r3, sp, #48
  324f08:	9002      	str	r0, [sp, #8]
  324f0a:	9103      	str	r1, [sp, #12]
  324f0c:	9800      	ldr	r0, [sp, #0]
  324f0e:	9901      	ldr	r1, [sp, #4]
  324f10:	4698      	mov	r8, r3
  324f12:	9a02      	ldr	r2, [sp, #8]
  324f14:	9b03      	ldr	r3, [sp, #12]
  324f16:	f759 ed80 	blx	27ea18 <_stack+0x1fea18>
  324f1a:	f759 ee44 	blx	27eba4 <_stack+0x1feba4>
  324f1e:	9a02      	ldr	r2, [sp, #8]
  324f20:	9b03      	ldr	r3, [sp, #12]
  324f22:	900c      	str	r0, [sp, #48]
  324f24:	9800      	ldr	r0, [sp, #0]
  324f26:	9901      	ldr	r1, [sp, #4]
  324f28:	f75a e81c 	blx	27ef64 <_stack+0x1fef64>
  324f2c:	f759 ee3a 	blx	27eba4 <_stack+0x1feba4>
  324f30:	4643      	mov	r3, r8
  324f32:	6058      	str	r0, [r3, #4]
  324f34:	9800      	ldr	r0, [sp, #0]
  324f36:	9901      	ldr	r1, [sp, #4]
  324f38:	4a2d      	ldr	r2, [pc, #180]	(324ff0 <_ZN5Metro10turnTowardEN6glitch4core8vector3dIfEEf+0x1a0>)
  324f3a:	4b2e      	ldr	r3, [pc, #184]	(324ff4 <_ZN5Metro10turnTowardEN6glitch4core8vector3dIfEEf+0x1a4>)
  324f3c:	f759 efb8 	blx	27eeb0 <_stack+0x1feeb0>
  324f40:	1c02      	adds	r2, r0, #0
  324f42:	1c0b      	adds	r3, r1, #0
  324f44:	9806      	ldr	r0, [sp, #24]
  324f46:	9907      	ldr	r1, [sp, #28]
  324f48:	f759 ed66 	blx	27ea18 <_stack+0x1fea18>
  324f4c:	f759 ee2a 	blx	27eba4 <_stack+0x1feba4>
  324f50:	4643      	mov	r3, r8
  324f52:	6098      	str	r0, [r3, #8]
  324f54:	9802      	ldr	r0, [sp, #8]
  324f56:	9903      	ldr	r1, [sp, #12]
  324f58:	4a25      	ldr	r2, [pc, #148]	(324ff0 <_ZN5Metro10turnTowardEN6glitch4core8vector3dIfEEf+0x1a0>)
  324f5a:	4b26      	ldr	r3, [pc, #152]	(324ff4 <_ZN5Metro10turnTowardEN6glitch4core8vector3dIfEEf+0x1a4>)
  324f5c:	f759 efa8 	blx	27eeb0 <_stack+0x1feeb0>
  324f60:	1c02      	adds	r2, r0, #0
  324f62:	1c0b      	adds	r3, r1, #0
  324f64:	9804      	ldr	r0, [sp, #16]
  324f66:	9905      	ldr	r1, [sp, #20]
  324f68:	f759 effc 	blx	27ef64 <_stack+0x1fef64>
  324f6c:	f759 ee1a 	blx	27eba4 <_stack+0x1feba4>
  324f70:	4643      	mov	r3, r8
  324f72:	60d8      	str	r0, [r3, #12]
  324f74:	ae08      	add	r6, sp, #32
  324f76:	4640      	mov	r0, r8
  324f78:	f76a ff2e 	bl	28fdd8 <_ZN6glitch4core10quaternion9normalizeEv>
  324f7c:	4642      	mov	r2, r8
  324f7e:	1c30      	adds	r0, r6, #0
  324f80:	4651      	mov	r1, sl
  324f82:	f7e6 ff4d 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  324f86:	1c28      	adds	r0, r5, #0
  324f88:	1c31      	adds	r1, r6, #0
  324f8a:	47c8      	blx	r9
  324f8c:	6823      	ldr	r3, [r4, #0]
  324f8e:	ad10      	add	r5, sp, #64
  324f90:	1c21      	adds	r1, r4, #0
  324f92:	6e9b      	ldr	r3, [r3, #104]
  324f94:	1c28      	adds	r0, r5, #0
  324f96:	4798      	blx	r3
  324f98:	6839      	ldr	r1, [r7, #0]
  324f9a:	9810      	ldr	r0, [sp, #64]
  324f9c:	f75a e8f6 	blx	27f18c <_stack+0x1ff18c>
  324fa0:	6879      	ldr	r1, [r7, #4]
  324fa2:	1c06      	adds	r6, r0, #0
  324fa4:	6868      	ldr	r0, [r5, #4]
  324fa6:	f75a e8f2 	blx	27f18c <_stack+0x1ff18c>
  324faa:	1c01      	adds	r1, r0, #0
  324fac:	1c30      	adds	r0, r6, #0
  324fae:	f75a e816 	blx	27efdc <_stack+0x1fefdc>
  324fb2:	68b9      	ldr	r1, [r7, #8]
  324fb4:	1c06      	adds	r6, r0, #0
  324fb6:	68a8      	ldr	r0, [r5, #8]
  324fb8:	f75a e8e8 	blx	27f18c <_stack+0x1ff18c>
  324fbc:	1c01      	adds	r1, r0, #0
  324fbe:	1c30      	adds	r0, r6, #0
  324fc0:	f75a e80c 	blx	27efdc <_stack+0x1fefdc>
  324fc4:	490e      	ldr	r1, [pc, #56]	(325000 <_ZN5Metro10turnTowardEN6glitch4core8vector3dIfEEf+0x1b0>)
  324fc6:	2400      	movs	r4, #0
  324fc8:	f759 ee0a 	blx	27ebe0 <_stack+0x1febe0>
  324fcc:	2800      	cmp	r0, #0
  324fce:	d000      	beq.n	324fd2 <_ZN5Metro10turnTowardEN6glitch4core8vector3dIfEEf+0x182>
  324fd0:	2401      	movs	r4, #1
  324fd2:	0624      	lsls	r4, r4, #24
  324fd4:	b016      	add	sp, #88
  324fd6:	0e20      	lsrs	r0, r4, #24
  324fd8:	bc1c      	pop	{r2, r3, r4}
  324fda:	4690      	mov	r8, r2
  324fdc:	4699      	mov	r9, r3
  324fde:	46a2      	mov	sl, r4
  324fe0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  324fe2:	26fe      	movs	r6, #254
  324fe4:	05b6      	lsls	r6, r6, #22
  324fe6:	e75f      	b.n	324ea8 <_ZN5Metro10turnTowardEN6glitch4core8vector3dIfEEf+0x58>
  324fe8:	00000000 	.word	0x00000000
  324fec:	3fe00000 	.word	0x3fe00000
  324ff0:	00000000 	.word	0x00000000
  324ff4:	00000000 	.word	0x00000000
  324ff8:	bf800000 	.word	0xbf800000
  324ffc:	bc8efa35 	.word	0xbc8efa35
  325000:	bf7d70a4 	.word	0xbf7d70a4
