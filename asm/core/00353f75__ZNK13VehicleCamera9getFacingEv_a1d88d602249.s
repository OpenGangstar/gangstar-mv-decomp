/* _ZNK13VehicleCamera9getFacingEv
 * VehicleCamera::getFacing() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58065
 * Address: 0x00353f75  Size: 0xbc
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleCamera
 * Source file candidate: VehicleCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58065
 * Status: analysis listing
 */

00353f74 <_ZNK13VehicleCamera9getFacingEv>:
  353f74:	b5f0      	push	{r4, r5, r6, r7, lr}
  353f76:	4657      	mov	r7, sl
  353f78:	4646      	mov	r6, r8
  353f7a:	b4c0      	push	{r6, r7}
  353f7c:	2500      	movs	r5, #0
  353f7e:	6005      	str	r5, [r0, #0]
  353f80:	6045      	str	r5, [r0, #4]
  353f82:	6085      	str	r5, [r0, #8]
  353f84:	1c0e      	adds	r6, r1, #0
  353f86:	6849      	ldr	r1, [r1, #4]
  353f88:	b085      	sub	sp, #20
  353f8a:	1c04      	adds	r4, r0, #0
  353f8c:	2900      	cmp	r1, #0
  353f8e:	d049      	beq.n	354024 <_ZNK13VehicleCamera9getFacingEv+0xb0>
  353f90:	680b      	ldr	r3, [r1, #0]
  353f92:	af01      	add	r7, sp, #4
  353f94:	1c38      	adds	r0, r7, #0
  353f96:	6ddb      	ldr	r3, [r3, #92]
  353f98:	4798      	blx	r3
  353f9a:	68b1      	ldr	r1, [r6, #8]
  353f9c:	9801      	ldr	r0, [sp, #4]
  353f9e:	f72a ec82 	blx	27e8a4 <_stack+0x1fe8a4>
  353fa2:	68f1      	ldr	r1, [r6, #12]
  353fa4:	4680      	mov	r8, r0
  353fa6:	6878      	ldr	r0, [r7, #4]
  353fa8:	f72a ec7c 	blx	27e8a4 <_stack+0x1fe8a4>
  353fac:	6931      	ldr	r1, [r6, #16]
  353fae:	4682      	mov	sl, r0
  353fb0:	68b8      	ldr	r0, [r7, #8]
  353fb2:	f72a ec78 	blx	27e8a4 <_stack+0x1fe8a4>
  353fb6:	4643      	mov	r3, r8
  353fb8:	6023      	str	r3, [r4, #0]
  353fba:	4653      	mov	r3, sl
  353fbc:	6063      	str	r3, [r4, #4]
  353fbe:	2380      	movs	r3, #128
  353fc0:	061b      	lsls	r3, r3, #24
  353fc2:	1c29      	adds	r1, r5, #0
  353fc4:	60a0      	str	r0, [r4, #8]
  353fc6:	1c1f      	adds	r7, r3, #0
  353fc8:	1c06      	adds	r6, r0, #0
  353fca:	f72b e8e0 	blx	27f18c <_stack+0x1ff18c>
  353fce:	4457      	add	r7, sl
  353fd0:	1c01      	adds	r1, r0, #0
  353fd2:	1c38      	adds	r0, r7, #0
  353fd4:	f72b e802 	blx	27efdc <_stack+0x1fefdc>
  353fd8:	2380      	movs	r3, #128
  353fda:	061b      	lsls	r3, r3, #24
  353fdc:	6020      	str	r0, [r4, #0]
  353fde:	1c29      	adds	r1, r5, #0
  353fe0:	18f0      	adds	r0, r6, r3
  353fe2:	f72b e8d4 	blx	27f18c <_stack+0x1ff18c>
  353fe6:	1c01      	adds	r1, r0, #0
  353fe8:	4640      	mov	r0, r8
  353fea:	f72a eff8 	blx	27efdc <_stack+0x1fefdc>
  353fee:	2380      	movs	r3, #128
  353ff0:	061b      	lsls	r3, r3, #24
  353ff2:	6060      	str	r0, [r4, #4]
  353ff4:	1c18      	adds	r0, r3, #0
  353ff6:	1c29      	adds	r1, r5, #0
  353ff8:	4440      	add	r0, r8
  353ffa:	f72b e8c8 	blx	27f18c <_stack+0x1ff18c>
  353ffe:	1c29      	adds	r1, r5, #0
  354000:	1c06      	adds	r6, r0, #0
  354002:	4650      	mov	r0, sl
  354004:	f72b e8c2 	blx	27f18c <_stack+0x1ff18c>
  354008:	1c01      	adds	r1, r0, #0
  35400a:	1c30      	adds	r0, r6, #0
  35400c:	f72a efe6 	blx	27efdc <_stack+0x1fefdc>
  354010:	60a0      	str	r0, [r4, #8]
  354012:	1c20      	adds	r0, r4, #0
  354014:	f73b ff30 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  354018:	6803      	ldr	r3, [r0, #0]
  35401a:	6023      	str	r3, [r4, #0]
  35401c:	6843      	ldr	r3, [r0, #4]
  35401e:	6063      	str	r3, [r4, #4]
  354020:	6883      	ldr	r3, [r0, #8]
  354022:	60a3      	str	r3, [r4, #8]
  354024:	b005      	add	sp, #20
  354026:	1c20      	adds	r0, r4, #0
  354028:	bc0c      	pop	{r2, r3}
  35402a:	4690      	mov	r8, r2
  35402c:	469a      	mov	sl, r3
  35402e:	bdf0      	pop	{r4, r5, r6, r7, pc}
