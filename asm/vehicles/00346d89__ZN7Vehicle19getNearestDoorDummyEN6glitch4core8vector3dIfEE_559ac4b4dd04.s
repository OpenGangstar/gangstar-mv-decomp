/* _ZN7Vehicle19getNearestDoorDummyEN6glitch4core8vector3dIfEE
 * Vehicle::getNearestDoorDummy(glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46052
 * Address: 0x00346d89  Size: 0x104
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46052
 * Status: analysis listing
 */

00346d88 <_ZN7Vehicle19getNearestDoorDummyEN6glitch4core8vector3dIfEE>:
  346d88:	b5f0      	push	{r4, r5, r6, r7, lr}
  346d8a:	465f      	mov	r7, fp
  346d8c:	4656      	mov	r6, sl
  346d8e:	464d      	mov	r5, r9
  346d90:	4644      	mov	r4, r8
  346d92:	b4f0      	push	{r4, r5, r6, r7}
  346d94:	2700      	movs	r7, #0
  346d96:	24a8      	movs	r4, #168
  346d98:	608f      	str	r7, [r1, #8]
  346d9a:	0064      	lsls	r4, r4, #1
  346d9c:	1c0d      	adds	r5, r1, #0
  346d9e:	5901      	ldr	r1, [r0, r4]
  346da0:	b089      	sub	sp, #36
  346da2:	1c06      	adds	r6, r0, #0
  346da4:	2900      	cmp	r1, #0
  346da6:	d107      	bne.n	346db8 <_ZN7Vehicle19getNearestDoorDummyEN6glitch4core8vector3dIfEE+0x30>
  346da8:	2000      	movs	r0, #0
  346daa:	b009      	add	sp, #36
  346dac:	bc3c      	pop	{r2, r3, r4, r5}
  346dae:	4690      	mov	r8, r2
  346db0:	4699      	mov	r9, r3
  346db2:	46a2      	mov	sl, r4
  346db4:	46ab      	mov	fp, r5
  346db6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  346db8:	ab05      	add	r3, sp, #20
  346dba:	4698      	mov	r8, r3
  346dbc:	1c18      	adds	r0, r3, #0
  346dbe:	f0a2 fbef 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  346dc2:	4643      	mov	r3, r8
  346dc4:	609f      	str	r7, [r3, #8]
  346dc6:	27aa      	movs	r7, #170
  346dc8:	007f      	lsls	r7, r7, #1
  346dca:	59f1      	ldr	r1, [r6, r7]
  346dcc:	2900      	cmp	r1, #0
  346dce:	d0eb      	beq.n	346da8 <_ZN7Vehicle19getNearestDoorDummyEN6glitch4core8vector3dIfEE+0x20>
  346dd0:	466b      	mov	r3, sp
  346dd2:	3308      	adds	r3, #8
  346dd4:	1c18      	adds	r0, r3, #0
  346dd6:	9301      	str	r3, [sp, #4]
  346dd8:	f0a2 fbe2 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  346ddc:	682b      	ldr	r3, [r5, #0]
  346dde:	9905      	ldr	r1, [sp, #20]
  346de0:	1c18      	adds	r0, r3, #0
  346de2:	469b      	mov	fp, r3
  346de4:	f737 ed5e 	blx	27e8a4 <_stack+0x1fe8a4>
  346de8:	686b      	ldr	r3, [r5, #4]
  346dea:	4682      	mov	sl, r0
  346dec:	9300      	str	r3, [sp, #0]
  346dee:	1c18      	adds	r0, r3, #0
  346df0:	4643      	mov	r3, r8
  346df2:	6859      	ldr	r1, [r3, #4]
  346df4:	f737 ed56 	blx	27e8a4 <_stack+0x1fe8a4>
  346df8:	68ad      	ldr	r5, [r5, #8]
  346dfa:	4643      	mov	r3, r8
  346dfc:	6899      	ldr	r1, [r3, #8]
  346dfe:	4681      	mov	r9, r0
  346e00:	1c28      	adds	r0, r5, #0
  346e02:	f737 ed50 	blx	27e8a4 <_stack+0x1fe8a4>
  346e06:	4651      	mov	r1, sl
  346e08:	4680      	mov	r8, r0
  346e0a:	4650      	mov	r0, sl
  346e0c:	f738 e9be 	blx	27f18c <_stack+0x1ff18c>
  346e10:	4649      	mov	r1, r9
  346e12:	4682      	mov	sl, r0
  346e14:	4648      	mov	r0, r9
  346e16:	f738 e9ba 	blx	27f18c <_stack+0x1ff18c>
  346e1a:	1c01      	adds	r1, r0, #0
  346e1c:	4650      	mov	r0, sl
  346e1e:	f738 e8de 	blx	27efdc <_stack+0x1fefdc>
  346e22:	4641      	mov	r1, r8
  346e24:	4682      	mov	sl, r0
  346e26:	4640      	mov	r0, r8
  346e28:	f738 e9b0 	blx	27f18c <_stack+0x1ff18c>
  346e2c:	1c01      	adds	r1, r0, #0
  346e2e:	4650      	mov	r0, sl
  346e30:	f738 e8d4 	blx	27efdc <_stack+0x1fefdc>
  346e34:	9902      	ldr	r1, [sp, #8]
  346e36:	4681      	mov	r9, r0
  346e38:	4658      	mov	r0, fp
  346e3a:	f737 ed34 	blx	27e8a4 <_stack+0x1fe8a4>
  346e3e:	9b01      	ldr	r3, [sp, #4]
  346e40:	4680      	mov	r8, r0
  346e42:	9800      	ldr	r0, [sp, #0]
  346e44:	6859      	ldr	r1, [r3, #4]
  346e46:	f737 ed2e 	blx	27e8a4 <_stack+0x1fe8a4>
  346e4a:	4641      	mov	r1, r8
  346e4c:	4682      	mov	sl, r0
  346e4e:	4640      	mov	r0, r8
  346e50:	f738 e99c 	blx	27f18c <_stack+0x1ff18c>
  346e54:	4651      	mov	r1, sl
  346e56:	4680      	mov	r8, r0
  346e58:	4650      	mov	r0, sl
  346e5a:	f738 e998 	blx	27f18c <_stack+0x1ff18c>
  346e5e:	1c01      	adds	r1, r0, #0
  346e60:	4640      	mov	r0, r8
  346e62:	f738 e8bc 	blx	27efdc <_stack+0x1fefdc>
  346e66:	1c29      	adds	r1, r5, #0
  346e68:	4680      	mov	r8, r0
  346e6a:	1c28      	adds	r0, r5, #0
  346e6c:	f738 e98e 	blx	27f18c <_stack+0x1ff18c>
  346e70:	1c01      	adds	r1, r0, #0
  346e72:	4640      	mov	r0, r8
  346e74:	f738 e8b2 	blx	27efdc <_stack+0x1fefdc>
  346e78:	1c01      	adds	r1, r0, #0
  346e7a:	4648      	mov	r0, r9
  346e7c:	f737 eeb0 	blx	27ebe0 <_stack+0x1febe0>
  346e80:	2800      	cmp	r0, #0
  346e82:	d101      	bne.n	346e88 <_ZN7Vehicle19getNearestDoorDummyEN6glitch4core8vector3dIfEE+0x100>
  346e84:	59f0      	ldr	r0, [r6, r7]
  346e86:	e790      	b.n	346daa <_ZN7Vehicle19getNearestDoorDummyEN6glitch4core8vector3dIfEE+0x22>
  346e88:	5930      	ldr	r0, [r6, r4]
  346e8a:	e78e      	b.n	346daa <_ZN7Vehicle19getNearestDoorDummyEN6glitch4core8vector3dIfEE+0x22>
