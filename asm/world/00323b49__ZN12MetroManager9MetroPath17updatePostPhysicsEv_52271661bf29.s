/* _ZN12MetroManager9MetroPath17updatePostPhysicsEv
 * MetroManager::MetroPath::updatePostPhysics()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48619
 * Address: 0x00323b49  Size: 0xf6
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MetroManager
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48619
 * Status: analysis listing
 */

00323b48 <_ZN12MetroManager9MetroPath17updatePostPhysicsEv>:
  323b48:	b5f0      	push	{r4, r5, r6, r7, lr}
  323b4a:	4657      	mov	r7, sl
  323b4c:	4646      	mov	r6, r8
  323b4e:	b4c0      	push	{r6, r7}
  323b50:	1c04      	adds	r4, r0, #0
  323b52:	6800      	ldr	r0, [r0, #0]
  323b54:	b099      	sub	sp, #100
  323b56:	2800      	cmp	r0, #0
  323b58:	d05c      	beq.n	323c14 <_ZN12MetroManager9MetroPath17updatePostPhysicsEv+0xcc>
  323b5a:	6803      	ldr	r3, [r0, #0]
  323b5c:	6fdb      	ldr	r3, [r3, #124]
  323b5e:	4798      	blx	r3
  323b60:	2800      	cmp	r0, #0
  323b62:	d057      	beq.n	323c14 <_ZN12MetroManager9MetroPath17updatePostPhysicsEv+0xcc>
  323b64:	2300      	movs	r3, #0
  323b66:	ae13      	add	r6, sp, #76
  323b68:	af0d      	add	r7, sp, #52
  323b6a:	6073      	str	r3, [r6, #4]
  323b6c:	60b3      	str	r3, [r6, #8]
  323b6e:	ad10      	add	r5, sp, #64
  323b70:	607b      	str	r3, [r7, #4]
  323b72:	60bb      	str	r3, [r7, #8]
  323b74:	6be1      	ldr	r1, [r4, #60]
  323b76:	9313      	str	r3, [sp, #76]
  323b78:	9310      	str	r3, [sp, #64]
  323b7a:	606b      	str	r3, [r5, #4]
  323b7c:	60ab      	str	r3, [r5, #8]
  323b7e:	930d      	str	r3, [sp, #52]
  323b80:	68a3      	ldr	r3, [r4, #8]
  323b82:	1c32      	adds	r2, r6, #0
  323b84:	6860      	ldr	r0, [r4, #4]
  323b86:	185b      	adds	r3, r3, r1
  323b88:	9316      	str	r3, [sp, #88]
  323b8a:	9117      	str	r1, [sp, #92]
  323b8c:	f003 f904 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  323b90:	9916      	ldr	r1, [sp, #88]
  323b92:	1c2a      	adds	r2, r5, #0
  323b94:	6860      	ldr	r0, [r4, #4]
  323b96:	f003 f8ff 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  323b9a:	9b13      	ldr	r3, [sp, #76]
  323b9c:	aa01      	add	r2, sp, #4
  323b9e:	4690      	mov	r8, r2
  323ba0:	9301      	str	r3, [sp, #4]
  323ba2:	6873      	ldr	r3, [r6, #4]
  323ba4:	6053      	str	r3, [r2, #4]
  323ba6:	68b3      	ldr	r3, [r6, #8]
  323ba8:	ae07      	add	r6, sp, #28
  323baa:	6093      	str	r3, [r2, #8]
  323bac:	9b10      	ldr	r3, [sp, #64]
  323bae:	60d3      	str	r3, [r2, #12]
  323bb0:	686b      	ldr	r3, [r5, #4]
  323bb2:	6113      	str	r3, [r2, #16]
  323bb4:	68ab      	ldr	r3, [r5, #8]
  323bb6:	6153      	str	r3, [r2, #20]
  323bb8:	6821      	ldr	r1, [r4, #0]
  323bba:	ab0a      	add	r3, sp, #40
  323bbc:	469a      	mov	sl, r3
  323bbe:	680b      	ldr	r3, [r1, #0]
  323bc0:	4650      	mov	r0, sl
  323bc2:	6ddb      	ldr	r3, [r3, #92]
  323bc4:	4798      	blx	r3
  323bc6:	1c30      	adds	r0, r6, #0
  323bc8:	4641      	mov	r1, r8
  323bca:	4652      	mov	r2, sl
  323bcc:	f778 fd34 	bl	29c638 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE>
  323bd0:	6872      	ldr	r2, [r6, #4]
  323bd2:	68b6      	ldr	r6, [r6, #8]
  323bd4:	9807      	ldr	r0, [sp, #28]
  323bd6:	607a      	str	r2, [r7, #4]
  323bd8:	60be      	str	r6, [r7, #8]
  323bda:	9910      	ldr	r1, [sp, #64]
  323bdc:	900d      	str	r0, [sp, #52]
  323bde:	4690      	mov	r8, r2
  323be0:	f75a ecce 	blx	27e580 <_stack+0x1fe580>
  323be4:	2800      	cmp	r0, #0
  323be6:	d11a      	bne.n	323c1e <_ZN12MetroManager9MetroPath17updatePostPhysicsEv+0xd6>
  323be8:	1c20      	adds	r0, r4, #0
  323bea:	a917      	add	r1, sp, #92
  323bec:	aa16      	add	r2, sp, #88
  323bee:	f7ff fdb1 	bl	323754 <_ZN12MetroManager9MetroPath14updateVelocityERKjS2_>
  323bf2:	6820      	ldr	r0, [r4, #0]
  323bf4:	23dc      	movs	r3, #220
  323bf6:	1c39      	adds	r1, r7, #0
  323bf8:	6802      	ldr	r2, [r0, #0]
  323bfa:	58d3      	ldr	r3, [r2, r3]
  323bfc:	1c3a      	adds	r2, r7, #0
  323bfe:	4798      	blx	r3
  323c00:	6820      	ldr	r0, [r4, #0]
  323c02:	23e0      	movs	r3, #224
  323c04:	6802      	ldr	r2, [r0, #0]
  323c06:	58d3      	ldr	r3, [r2, r3]
  323c08:	4798      	blx	r3
  323c0a:	6820      	ldr	r0, [r4, #0]
  323c0c:	23d8      	movs	r3, #216
  323c0e:	6802      	ldr	r2, [r0, #0]
  323c10:	58d3      	ldr	r3, [r2, r3]
  323c12:	4798      	blx	r3
  323c14:	b019      	add	sp, #100
  323c16:	bc0c      	pop	{r2, r3}
  323c18:	4690      	mov	r8, r2
  323c1a:	469a      	mov	sl, r3
  323c1c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  323c1e:	4640      	mov	r0, r8
  323c20:	6869      	ldr	r1, [r5, #4]
  323c22:	f75a ecae 	blx	27e580 <_stack+0x1fe580>
  323c26:	2800      	cmp	r0, #0
  323c28:	d0de      	beq.n	323be8 <_ZN12MetroManager9MetroPath17updatePostPhysicsEv+0xa0>
  323c2a:	1c30      	adds	r0, r6, #0
  323c2c:	68a9      	ldr	r1, [r5, #8]
  323c2e:	f75a eca8 	blx	27e580 <_stack+0x1fe580>
  323c32:	2800      	cmp	r0, #0
  323c34:	d0d8      	beq.n	323be8 <_ZN12MetroManager9MetroPath17updatePostPhysicsEv+0xa0>
  323c36:	1c20      	adds	r0, r4, #0
  323c38:	f7ff fe60 	bl	3238fc <_ZN12MetroManager9MetroPath10callibrateEv>
  323c3c:	e7d9      	b.n	323bf2 <_ZN12MetroManager9MetroPath17updatePostPhysicsEv+0xaa>
