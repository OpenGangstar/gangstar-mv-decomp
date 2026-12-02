/* _ZN12MetroManager9MetroPath16updatePrePhysicsEv
 * MetroManager::MetroPath::updatePrePhysics()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53112
 * Address: 0x00323c6d  Size: 0xbe
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MetroManager
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53112
 * Status: analysis listing
 */

00323c6c <_ZN12MetroManager9MetroPath16updatePrePhysicsEv>:
  323c6c:	b5f0      	push	{r4, r5, r6, r7, lr}
  323c6e:	4647      	mov	r7, r8
  323c70:	b480      	push	{r7}
  323c72:	1c04      	adds	r4, r0, #0
  323c74:	6800      	ldr	r0, [r0, #0]
  323c76:	b094      	sub	sp, #80
  323c78:	2800      	cmp	r0, #0
  323c7a:	d042      	beq.n	323d02 <_ZN12MetroManager9MetroPath16updatePrePhysicsEv+0x96>
  323c7c:	6803      	ldr	r3, [r0, #0]
  323c7e:	6fdb      	ldr	r3, [r3, #124]
  323c80:	4798      	blx	r3
  323c82:	2800      	cmp	r0, #0
  323c84:	d03d      	beq.n	323d02 <_ZN12MetroManager9MetroPath16updatePrePhysicsEv+0x96>
  323c86:	2300      	movs	r3, #0
  323c88:	ae0f      	add	r6, sp, #60
  323c8a:	6073      	str	r3, [r6, #4]
  323c8c:	60b3      	str	r3, [r6, #8]
  323c8e:	ad0c      	add	r5, sp, #48
  323c90:	6be1      	ldr	r1, [r4, #60]
  323c92:	930f      	str	r3, [sp, #60]
  323c94:	930c      	str	r3, [sp, #48]
  323c96:	606b      	str	r3, [r5, #4]
  323c98:	60ab      	str	r3, [r5, #8]
  323c9a:	68a3      	ldr	r3, [r4, #8]
  323c9c:	1c32      	adds	r2, r6, #0
  323c9e:	6860      	ldr	r0, [r4, #4]
  323ca0:	185b      	adds	r3, r3, r1
  323ca2:	9312      	str	r3, [sp, #72]
  323ca4:	9113      	str	r1, [sp, #76]
  323ca6:	f003 f877 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  323caa:	1c2a      	adds	r2, r5, #0
  323cac:	9912      	ldr	r1, [sp, #72]
  323cae:	6860      	ldr	r0, [r4, #4]
  323cb0:	f003 f872 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  323cb4:	9b0f      	ldr	r3, [sp, #60]
  323cb6:	466f      	mov	r7, sp
  323cb8:	9300      	str	r3, [sp, #0]
  323cba:	6873      	ldr	r3, [r6, #4]
  323cbc:	607b      	str	r3, [r7, #4]
  323cbe:	68b3      	ldr	r3, [r6, #8]
  323cc0:	ae06      	add	r6, sp, #24
  323cc2:	60bb      	str	r3, [r7, #8]
  323cc4:	9b0c      	ldr	r3, [sp, #48]
  323cc6:	60fb      	str	r3, [r7, #12]
  323cc8:	686b      	ldr	r3, [r5, #4]
  323cca:	613b      	str	r3, [r7, #16]
  323ccc:	68ab      	ldr	r3, [r5, #8]
  323cce:	617b      	str	r3, [r7, #20]
  323cd0:	6821      	ldr	r1, [r4, #0]
  323cd2:	ab09      	add	r3, sp, #36
  323cd4:	4698      	mov	r8, r3
  323cd6:	680b      	ldr	r3, [r1, #0]
  323cd8:	4640      	mov	r0, r8
  323cda:	6ddb      	ldr	r3, [r3, #92]
  323cdc:	4798      	blx	r3
  323cde:	1c30      	adds	r0, r6, #0
  323ce0:	4669      	mov	r1, sp
  323ce2:	4642      	mov	r2, r8
  323ce4:	f778 fca8 	bl	29c638 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE>
  323ce8:	9806      	ldr	r0, [sp, #24]
  323cea:	990c      	ldr	r1, [sp, #48]
  323cec:	6877      	ldr	r7, [r6, #4]
  323cee:	68b6      	ldr	r6, [r6, #8]
  323cf0:	f75a ec46 	blx	27e580 <_stack+0x1fe580>
  323cf4:	2800      	cmp	r0, #0
  323cf6:	d108      	bne.n	323d0a <_ZN12MetroManager9MetroPath16updatePrePhysicsEv+0x9e>
  323cf8:	1c20      	adds	r0, r4, #0
  323cfa:	a913      	add	r1, sp, #76
  323cfc:	aa12      	add	r2, sp, #72
  323cfe:	f7ff fd29 	bl	323754 <_ZN12MetroManager9MetroPath14updateVelocityERKjS2_>
  323d02:	b014      	add	sp, #80
  323d04:	bc04      	pop	{r2}
  323d06:	4690      	mov	r8, r2
  323d08:	bdf0      	pop	{r4, r5, r6, r7, pc}
  323d0a:	1c38      	adds	r0, r7, #0
  323d0c:	6869      	ldr	r1, [r5, #4]
  323d0e:	f75a ec38 	blx	27e580 <_stack+0x1fe580>
  323d12:	2800      	cmp	r0, #0
  323d14:	d0f0      	beq.n	323cf8 <_ZN12MetroManager9MetroPath16updatePrePhysicsEv+0x8c>
  323d16:	1c30      	adds	r0, r6, #0
  323d18:	68a9      	ldr	r1, [r5, #8]
  323d1a:	f75a ec32 	blx	27e580 <_stack+0x1fe580>
  323d1e:	2800      	cmp	r0, #0
  323d20:	d0ea      	beq.n	323cf8 <_ZN12MetroManager9MetroPath16updatePrePhysicsEv+0x8c>
  323d22:	1c20      	adds	r0, r4, #0
  323d24:	f7ff fdea 	bl	3238fc <_ZN12MetroManager9MetroPath10callibrateEv>
  323d28:	e7e6      	b.n	323cf8 <_ZN12MetroManager9MetroPath16updatePrePhysicsEv+0x8c>
