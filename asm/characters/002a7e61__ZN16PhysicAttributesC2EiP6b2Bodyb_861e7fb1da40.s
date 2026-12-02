/* _ZN16PhysicAttributesC2EiP6b2Bodyb
 * PhysicAttributes::PhysicAttributes(int, b2Body*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72516
 * Address: 0x002a7e61  Size: 0xd8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72516
 * Status: analysis listing
 */

002a7e60 <_ZN16PhysicAttributesC2EiP6b2Bodyb>:
  2a7e60:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a7e62:	4657      	mov	r7, sl
  2a7e64:	464e      	mov	r6, r9
  2a7e66:	4645      	mov	r5, r8
  2a7e68:	b4e0      	push	{r5, r6, r7}
  2a7e6a:	4692      	mov	sl, r2
  2a7e6c:	4699      	mov	r9, r3
  2a7e6e:	2200      	movs	r2, #0
  2a7e70:	2300      	movs	r3, #0
  2a7e72:	6083      	str	r3, [r0, #8]
  2a7e74:	6143      	str	r3, [r0, #20]
  2a7e76:	6183      	str	r3, [r0, #24]
  2a7e78:	61c3      	str	r3, [r0, #28]
  2a7e7a:	6202      	str	r2, [r0, #32]
  2a7e7c:	6242      	str	r2, [r0, #36]
  2a7e7e:	6282      	str	r2, [r0, #40]
  2a7e80:	63c2      	str	r2, [r0, #60]
  2a7e82:	6402      	str	r2, [r0, #64]
  2a7e84:	6442      	str	r2, [r0, #68]
  2a7e86:	6483      	str	r3, [r0, #72]
  2a7e88:	64c3      	str	r3, [r0, #76]
  2a7e8a:	6503      	str	r3, [r0, #80]
  2a7e8c:	1c06      	adds	r6, r0, #0
  2a7e8e:	201a      	movs	r0, #26
  2a7e90:	4348      	muls	r0, r1
  2a7e92:	4f23      	ldr	r7, [pc, #140]	(2a7f20 <_ZN16PhysicAttributesC2EiP6b2Bodyb+0xc0>)
  2a7e94:	1c0c      	adds	r4, r1, #0
  2a7e96:	6371      	str	r1, [r6, #52]
  2a7e98:	4922      	ldr	r1, [pc, #136]	(2a7f24 <_ZN16PhysicAttributesC2EiP6b2Bodyb+0xc4>)
  2a7e9a:	447f      	add	r7, pc
  2a7e9c:	3001      	adds	r0, #1
  2a7e9e:	2302      	movs	r3, #2
  2a7ea0:	00c0      	lsls	r0, r0, #3
  2a7ea2:	1879      	adds	r1, r7, r1
  2a7ea4:	4a20      	ldr	r2, [pc, #128]	(2a7f28 <_ZN16PhysicAttributesC2EiP6b2Bodyb+0xc8>)
  2a7ea6:	f7d9 fb3b 	bl	281520 <_Z11CustomAllocjPKcii>
  2a7eaa:	23d0      	movs	r3, #208
  2a7eac:	6003      	str	r3, [r0, #0]
  2a7eae:	6044      	str	r4, [r0, #4]
  2a7eb0:	3008      	adds	r0, #8
  2a7eb2:	4680      	mov	r8, r0
  2a7eb4:	3c01      	subs	r4, #1
  2a7eb6:	d306      	bcc.n	2a7ec6 <_ZN16PhysicAttributesC2EiP6b2Bodyb+0x66>
  2a7eb8:	1c05      	adds	r5, r0, #0
  2a7eba:	1c28      	adds	r0, r5, #0
  2a7ebc:	f7fd f970 	bl	2a51a0 <_ZN10PhysicInfoC1Ev>
  2a7ec0:	35d0      	adds	r5, #208
  2a7ec2:	3c01      	subs	r4, #1
  2a7ec4:	d2f9      	bcs.n	2a7eba <_ZN16PhysicAttributesC2EiP6b2Bodyb+0x5a>
  2a7ec6:	4643      	mov	r3, r8
  2a7ec8:	6333      	str	r3, [r6, #48]
  2a7eca:	2300      	movs	r3, #0
  2a7ecc:	6573      	str	r3, [r6, #84]
  2a7ece:	2300      	movs	r3, #0
  2a7ed0:	64b3      	str	r3, [r6, #72]
  2a7ed2:	64f3      	str	r3, [r6, #76]
  2a7ed4:	6533      	str	r3, [r6, #80]
  2a7ed6:	4653      	mov	r3, sl
  2a7ed8:	6073      	str	r3, [r6, #4]
  2a7eda:	464b      	mov	r3, r9
  2a7edc:	2b00      	cmp	r3, #0
  2a7ede:	d00c      	beq.n	2a7efa <_ZN16PhysicAttributesC2EiP6b2Bodyb+0x9a>
  2a7ee0:	4a12      	ldr	r2, [pc, #72]	(2a7f2c <_ZN16PhysicAttributesC2EiP6b2Bodyb+0xcc>)
  2a7ee2:	2300      	movs	r3, #0
  2a7ee4:	58b9      	ldr	r1, [r7, r2]
  2a7ee6:	e002      	b.n	2a7eee <_ZN16PhysicAttributesC2EiP6b2Bodyb+0x8e>
  2a7ee8:	3301      	adds	r3, #1
  2a7eea:	2b32      	cmp	r3, #50
  2a7eec:	d005      	beq.n	2a7efa <_ZN16PhysicAttributesC2EiP6b2Bodyb+0x9a>
  2a7eee:	5cca      	ldrb	r2, [r1, r3]
  2a7ef0:	2a00      	cmp	r2, #0
  2a7ef2:	d1f9      	bne.n	2a7ee8 <_ZN16PhysicAttributesC2EiP6b2Bodyb+0x88>
  2a7ef4:	2201      	movs	r2, #1
  2a7ef6:	6033      	str	r3, [r6, #0]
  2a7ef8:	54ca      	strb	r2, [r1, r3]
  2a7efa:	4b0d      	ldr	r3, [pc, #52]	(2a7f30 <_ZN16PhysicAttributesC2EiP6b2Bodyb+0xd0>)
  2a7efc:	2200      	movs	r2, #0
  2a7efe:	1c30      	adds	r0, r6, #0
  2a7f00:	60f3      	str	r3, [r6, #12]
  2a7f02:	4b0c      	ldr	r3, [pc, #48]	(2a7f34 <_ZN16PhysicAttributesC2EiP6b2Bodyb+0xd4>)
  2a7f04:	6133      	str	r3, [r6, #16]
  2a7f06:	2300      	movs	r3, #0
  2a7f08:	6173      	str	r3, [r6, #20]
  2a7f0a:	61b3      	str	r3, [r6, #24]
  2a7f0c:	23fe      	movs	r3, #254
  2a7f0e:	059b      	lsls	r3, r3, #22
  2a7f10:	61f3      	str	r3, [r6, #28]
  2a7f12:	232c      	movs	r3, #44
  2a7f14:	54f2      	strb	r2, [r6, r3]
  2a7f16:	bc1c      	pop	{r2, r3, r4}
  2a7f18:	4690      	mov	r8, r2
  2a7f1a:	4699      	mov	r9, r3
  2a7f1c:	46a2      	mov	sl, r4
  2a7f1e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a7f20:	003cbcea 	.word	0x003cbcea
  2a7f24:	fff459bc 	.word	0xfff459bc
  2a7f28:	00000797 	.word	0x00000797
  2a7f2c:	00002d00 	.word	0x00002d00
  2a7f30:	c97423f0 	.word	0xc97423f0
  2a7f34:	497423f0 	.word	0x497423f0
