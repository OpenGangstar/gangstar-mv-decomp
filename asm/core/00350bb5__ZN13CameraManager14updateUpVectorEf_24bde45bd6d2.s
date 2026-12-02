/* _ZN13CameraManager14updateUpVectorEf
 * CameraManager::updateUpVector(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65930
 * Address: 0x00350bb5  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65930
 * Status: analysis listing
 */

00350bb4 <_ZN13CameraManager14updateUpVectorEf>:
  350bb4:	b5f0      	push	{r4, r5, r6, r7, lr}
  350bb6:	4657      	mov	r7, sl
  350bb8:	464e      	mov	r6, r9
  350bba:	4645      	mov	r5, r8
  350bbc:	b4e0      	push	{r5, r6, r7}
  350bbe:	b08e      	sub	sp, #56
  350bc0:	4689      	mov	r9, r1
  350bc2:	1c07      	adds	r7, r0, #0
  350bc4:	f7ff fe90 	bl	3508e8 <_ZNK13CameraManager9getLookAtEv>
  350bc8:	1c04      	adds	r4, r0, #0
  350bca:	1c38      	adds	r0, r7, #0
  350bcc:	f7ff fe1e 	bl	35080c <_ZNK13CameraManager11getPositionEv>
  350bd0:	1c05      	adds	r5, r0, #0
  350bd2:	6869      	ldr	r1, [r5, #4]
  350bd4:	6860      	ldr	r0, [r4, #4]
  350bd6:	f72d ee66 	blx	27e8a4 <_stack+0x1fe8a4>
  350bda:	68a9      	ldr	r1, [r5, #8]
  350bdc:	4680      	mov	r8, r0
  350bde:	68a0      	ldr	r0, [r4, #8]
  350be0:	f72d ee60 	blx	27e8a4 <_stack+0x1fe8a4>
  350be4:	6829      	ldr	r1, [r5, #0]
  350be6:	4682      	mov	sl, r0
  350be8:	6820      	ldr	r0, [r4, #0]
  350bea:	f72d ee5c 	blx	27e8a4 <_stack+0x1fe8a4>
  350bee:	ae0b      	add	r6, sp, #44
  350bf0:	4643      	mov	r3, r8
  350bf2:	6073      	str	r3, [r6, #4]
  350bf4:	4653      	mov	r3, sl
  350bf6:	900b      	str	r0, [sp, #44]
  350bf8:	60b3      	str	r3, [r6, #8]
  350bfa:	1c30      	adds	r0, r6, #0
  350bfc:	f73f f93c 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  350c00:	23fe      	movs	r3, #254
  350c02:	ac01      	add	r4, sp, #4
  350c04:	2500      	movs	r5, #0
  350c06:	059b      	lsls	r3, r3, #22
  350c08:	4649      	mov	r1, r9
  350c0a:	6065      	str	r5, [r4, #4]
  350c0c:	60a5      	str	r5, [r4, #8]
  350c0e:	60e3      	str	r3, [r4, #12]
  350c10:	1c32      	adds	r2, r6, #0
  350c12:	1c20      	adds	r0, r4, #0
  350c14:	4698      	mov	r8, r3
  350c16:	9501      	str	r5, [sp, #4]
  350c18:	f754 fa34 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  350c1c:	683e      	ldr	r6, [r7, #0]
  350c1e:	238a      	movs	r3, #138
  350c20:	005b      	lsls	r3, r3, #1
  350c22:	6832      	ldr	r2, [r6, #0]
  350c24:	1c21      	adds	r1, r4, #0
  350c26:	58d7      	ldr	r7, [r2, r3]
  350c28:	aa08      	add	r2, sp, #32
  350c2a:	4643      	mov	r3, r8
  350c2c:	6055      	str	r5, [r2, #4]
  350c2e:	9508      	str	r5, [sp, #32]
  350c30:	ad05      	add	r5, sp, #20
  350c32:	1c28      	adds	r0, r5, #0
  350c34:	6093      	str	r3, [r2, #8]
  350c36:	f73d fc85 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  350c3a:	1c30      	adds	r0, r6, #0
  350c3c:	1c29      	adds	r1, r5, #0
  350c3e:	47b8      	blx	r7
  350c40:	b00e      	add	sp, #56
  350c42:	bc1c      	pop	{r2, r3, r4}
  350c44:	4690      	mov	r8, r2
  350c46:	4699      	mov	r9, r3
  350c48:	46a2      	mov	sl, r4
  350c4a:	bdf0      	pop	{r4, r5, r6, r7, pc}
