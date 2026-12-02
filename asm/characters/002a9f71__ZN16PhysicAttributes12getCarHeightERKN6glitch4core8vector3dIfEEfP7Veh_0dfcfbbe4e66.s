/* _ZN16PhysicAttributes12getCarHeightERKN6glitch4core8vector3dIfEEfP7Vehiclef
 * PhysicAttributes::getCarHeight(glitch::core::vector3d<float> const&, float, Vehicle*, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51658
 * Address: 0x002a9f71  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51658
 * Status: analysis listing
 */

002a9f70 <_ZN16PhysicAttributes12getCarHeightERKN6glitch4core8vector3dIfEEfP7Vehiclef>:
  2a9f70:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a9f72:	465f      	mov	r7, fp
  2a9f74:	4656      	mov	r6, sl
  2a9f76:	464d      	mov	r5, r9
  2a9f78:	4644      	mov	r4, r8
  2a9f7a:	b4f0      	push	{r4, r5, r6, r7}
  2a9f7c:	4698      	mov	r8, r3
  2a9f7e:	23d1      	movs	r3, #209
  2a9f80:	009b      	lsls	r3, r3, #2
  2a9f82:	58d3      	ldr	r3, [r2, r3]
  2a9f84:	b08b      	sub	sp, #44
  2a9f86:	1c05      	adds	r5, r0, #0
  2a9f88:	468a      	mov	sl, r1
  2a9f8a:	2b00      	cmp	r3, #0
  2a9f8c:	d044      	beq.n	2aa018 <_ZN16PhysicAttributes12getCarHeightERKN6glitch4core8vector3dIfEEfP7Vehiclef+0xa8>
  2a9f8e:	23d2      	movs	r3, #210
  2a9f90:	009b      	lsls	r3, r3, #2
  2a9f92:	18d6      	adds	r6, r2, r3
  2a9f94:	1c30      	adds	r0, r6, #0
  2a9f96:	f7f9 fd53 	bl	2a3a40 <_ZNK13CollisionMesh7getAABBEv>
  2a9f9a:	6842      	ldr	r2, [r0, #4]
  2a9f9c:	682c      	ldr	r4, [r5, #0]
  2a9f9e:	1c03      	adds	r3, r0, #0
  2a9fa0:	4693      	mov	fp, r2
  2a9fa2:	6902      	ldr	r2, [r0, #16]
  2a9fa4:	6807      	ldr	r7, [r0, #0]
  2a9fa6:	68d9      	ldr	r1, [r3, #12]
  2a9fa8:	1c20      	adds	r0, r4, #0
  2a9faa:	4691      	mov	r9, r2
  2a9fac:	f7d4 ec44 	blx	27e838 <_stack+0x1fe838>
  2a9fb0:	2800      	cmp	r0, #0
  2a9fb2:	d131      	bne.n	2aa018 <_ZN16PhysicAttributes12getCarHeightERKN6glitch4core8vector3dIfEEfP7Vehiclef+0xa8>
  2a9fb4:	1c20      	adds	r0, r4, #0
  2a9fb6:	1c39      	adds	r1, r7, #0
  2a9fb8:	f7d4 ee12 	blx	27ebe0 <_stack+0x1febe0>
  2a9fbc:	2800      	cmp	r0, #0
  2a9fbe:	d12b      	bne.n	2aa018 <_ZN16PhysicAttributes12getCarHeightERKN6glitch4core8vector3dIfEEfP7Vehiclef+0xa8>
  2a9fc0:	686d      	ldr	r5, [r5, #4]
  2a9fc2:	4649      	mov	r1, r9
  2a9fc4:	1c28      	adds	r0, r5, #0
  2a9fc6:	f7d4 ec38 	blx	27e838 <_stack+0x1fe838>
  2a9fca:	2800      	cmp	r0, #0
  2a9fcc:	d124      	bne.n	2aa018 <_ZN16PhysicAttributes12getCarHeightERKN6glitch4core8vector3dIfEEfP7Vehiclef+0xa8>
  2a9fce:	1c28      	adds	r0, r5, #0
  2a9fd0:	4659      	mov	r1, fp
  2a9fd2:	f7d4 ee06 	blx	27ebe0 <_stack+0x1febe0>
  2a9fd6:	2800      	cmp	r0, #0
  2a9fd8:	d11e      	bne.n	2aa018 <_ZN16PhysicAttributes12getCarHeightERKN6glitch4core8vector3dIfEEfP7Vehiclef+0xa8>
  2a9fda:	4914      	ldr	r1, [pc, #80]	(2aa02c <_ZN16PhysicAttributes12getCarHeightERKN6glitch4core8vector3dIfEEfP7Vehiclef+0xbc>)
  2a9fdc:	4640      	mov	r0, r8
  2a9fde:	f7d4 ec62 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9fe2:	4669      	mov	r1, sp
  2a9fe4:	4653      	mov	r3, sl
  2a9fe6:	9400      	str	r4, [sp, #0]
  2a9fe8:	608b      	str	r3, [r1, #8]
  2a9fea:	60cc      	str	r4, [r1, #12]
  2a9fec:	2300      	movs	r3, #0
  2a9fee:	ac06      	add	r4, sp, #24
  2a9ff0:	6148      	str	r0, [r1, #20]
  2a9ff2:	9306      	str	r3, [sp, #24]
  2a9ff4:	6063      	str	r3, [r4, #4]
  2a9ff6:	60a3      	str	r3, [r4, #8]
  2a9ff8:	604d      	str	r5, [r1, #4]
  2a9ffa:	610d      	str	r5, [r1, #16]
  2a9ffc:	1c30      	adds	r0, r6, #0
  2a9ffe:	aa09      	add	r2, sp, #36
  2aa000:	1c23      	adds	r3, r4, #0
  2aa002:	f7ff ff39 	bl	2a9e78 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEE>
  2aa006:	2800      	cmp	r0, #0
  2aa008:	d006      	beq.n	2aa018 <_ZN16PhysicAttributes12getCarHeightERKN6glitch4core8vector3dIfEEfP7Vehiclef+0xa8>
  2aa00a:	68a4      	ldr	r4, [r4, #8]
  2aa00c:	4908      	ldr	r1, [pc, #32]	(2aa030 <_ZN16PhysicAttributes12getCarHeightERKN6glitch4core8vector3dIfEEfP7Vehiclef+0xc0>)
  2aa00e:	1c20      	adds	r0, r4, #0
  2aa010:	f7d4 ec12 	blx	27e838 <_stack+0x1fe838>
  2aa014:	2800      	cmp	r0, #0
  2aa016:	d100      	bne.n	2aa01a <_ZN16PhysicAttributes12getCarHeightERKN6glitch4core8vector3dIfEEfP7Vehiclef+0xaa>
  2aa018:	4c05      	ldr	r4, [pc, #20]	(2aa030 <_ZN16PhysicAttributes12getCarHeightERKN6glitch4core8vector3dIfEEfP7Vehiclef+0xc0>)
  2aa01a:	b00b      	add	sp, #44
  2aa01c:	1c20      	adds	r0, r4, #0
  2aa01e:	bc3c      	pop	{r2, r3, r4, r5}
  2aa020:	4690      	mov	r8, r2
  2aa022:	4699      	mov	r9, r3
  2aa024:	46a2      	mov	sl, r4
  2aa026:	46ab      	mov	fp, r5
  2aa028:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2aa02a:	46c0      	nop			(mov r8, r8)
  2aa02c:	42c80000 	.word	0x42c80000
  2aa030:	c97423f0 	.word	0xc97423f0
