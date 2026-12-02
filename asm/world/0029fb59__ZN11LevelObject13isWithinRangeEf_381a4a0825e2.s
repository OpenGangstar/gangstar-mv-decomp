/* _ZN11LevelObject13isWithinRangeEf
 * LevelObject::isWithinRange(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64992
 * Address: 0x0029fb59  Size: 0x9a
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64992
 * Status: analysis listing
 */

0029fb58 <_ZN11LevelObject13isWithinRangeEf>:
  29fb58:	b5f0      	push	{r4, r5, r6, r7, lr}
  29fb5a:	4647      	mov	r7, r8
  29fb5c:	b480      	push	{r7}
  29fb5e:	b084      	sub	sp, #16
  29fb60:	1c06      	adds	r6, r0, #0
  29fb62:	4688      	mov	r8, r1
  29fb64:	f0b1 f982 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  29fb68:	6800      	ldr	r0, [r0, #0]
  29fb6a:	23a0      	movs	r3, #160
  29fb6c:	ac01      	add	r4, sp, #4
  29fb6e:	6802      	ldr	r2, [r0, #0]
  29fb70:	58d3      	ldr	r3, [r2, r3]
  29fb72:	4798      	blx	r3
  29fb74:	6833      	ldr	r3, [r6, #0]
  29fb76:	1c05      	adds	r5, r0, #0
  29fb78:	1c31      	adds	r1, r6, #0
  29fb7a:	6ddb      	ldr	r3, [r3, #92]
  29fb7c:	1c20      	adds	r0, r4, #0
  29fb7e:	4798      	blx	r3
  29fb80:	6828      	ldr	r0, [r5, #0]
  29fb82:	9901      	ldr	r1, [sp, #4]
  29fb84:	f7de ee8e 	blx	27e8a4 <_stack+0x1fe8a4>
  29fb88:	6861      	ldr	r1, [r4, #4]
  29fb8a:	1c06      	adds	r6, r0, #0
  29fb8c:	6868      	ldr	r0, [r5, #4]
  29fb8e:	f7de ee8a 	blx	27e8a4 <_stack+0x1fe8a4>
  29fb92:	68a1      	ldr	r1, [r4, #8]
  29fb94:	1c07      	adds	r7, r0, #0
  29fb96:	68a8      	ldr	r0, [r5, #8]
  29fb98:	f7de ee84 	blx	27e8a4 <_stack+0x1fe8a4>
  29fb9c:	1c31      	adds	r1, r6, #0
  29fb9e:	1c04      	adds	r4, r0, #0
  29fba0:	1c30      	adds	r0, r6, #0
  29fba2:	f7df eaf4 	blx	27f18c <_stack+0x1ff18c>
  29fba6:	1c39      	adds	r1, r7, #0
  29fba8:	1c05      	adds	r5, r0, #0
  29fbaa:	1c38      	adds	r0, r7, #0
  29fbac:	f7df eaee 	blx	27f18c <_stack+0x1ff18c>
  29fbb0:	1c01      	adds	r1, r0, #0
  29fbb2:	1c28      	adds	r0, r5, #0
  29fbb4:	f7df ea12 	blx	27efdc <_stack+0x1fefdc>
  29fbb8:	1c21      	adds	r1, r4, #0
  29fbba:	1c05      	adds	r5, r0, #0
  29fbbc:	1c20      	adds	r0, r4, #0
  29fbbe:	f7df eae6 	blx	27f18c <_stack+0x1ff18c>
  29fbc2:	1c01      	adds	r1, r0, #0
  29fbc4:	1c28      	adds	r0, r5, #0
  29fbc6:	f7df ea0a 	blx	27efdc <_stack+0x1fefdc>
  29fbca:	f7df e888 	blx	27ecdc <_stack+0x1fecdc>
  29fbce:	f7de edb0 	blx	27e730 <_stack+0x1fe730>
  29fbd2:	f7de efe8 	blx	27eba4 <_stack+0x1feba4>
  29fbd6:	1c01      	adds	r1, r0, #0
  29fbd8:	4640      	mov	r0, r8
  29fbda:	2400      	movs	r4, #0
  29fbdc:	f7de eece 	blx	27e97c <_stack+0x1fe97c>
  29fbe0:	2800      	cmp	r0, #0
  29fbe2:	d000      	beq.n	29fbe6 <_ZN11LevelObject13isWithinRangeEf+0x8e>
  29fbe4:	2401      	movs	r4, #1
  29fbe6:	0624      	lsls	r4, r4, #24
  29fbe8:	b004      	add	sp, #16
  29fbea:	0e20      	lsrs	r0, r4, #24
  29fbec:	bc04      	pop	{r2}
  29fbee:	4690      	mov	r8, r2
  29fbf0:	bdf0      	pop	{r4, r5, r6, r7, pc}
