/* _Z12GetCenterPosii
 * GetCenterPos(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54829
 * Address: 0x002aee65  Size: 0x110
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GetCenterPos; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54829
 * Status: analysis listing
 */

002aee64 <_Z12GetCenterPosii>:
  2aee64:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2aee66:	4657      	mov	r7, sl
  2aee68:	4646      	mov	r6, r8
  2aee6a:	b4c0      	push	{r6, r7}
  2aee6c:	4b3d      	ldr	r3, [pc, #244]	(2aef64 <_Z12GetCenterPosii+0x100>)
  2aee6e:	1c04      	adds	r4, r0, #0
  2aee70:	4d3d      	ldr	r5, [pc, #244]	(2aef68 <_Z12GetCenterPosii+0x104>)
  2aee72:	483e      	ldr	r0, [pc, #248]	(2aef6c <_Z12GetCenterPosii+0x108>)
  2aee74:	447b      	add	r3, pc
  2aee76:	0089      	lsls	r1, r1, #2
  2aee78:	5818      	ldr	r0, [r3, r0]
  2aee7a:	595b      	ldr	r3, [r3, r5]
  2aee7c:	6800      	ldr	r0, [r0, #0]
  2aee7e:	681b      	ldr	r3, [r3, #0]
  2aee80:	58cb      	ldr	r3, [r1, r3]
  2aee82:	0051      	lsls	r1, r2, #1
  2aee84:	5ac9      	ldrh	r1, [r1, r3]
  2aee86:	004e      	lsls	r6, r1, #1
  2aee88:	1876      	adds	r6, r6, r1
  2aee8a:	1c51      	adds	r1, r2, #1
  2aee8c:	3202      	adds	r2, #2
  2aee8e:	0052      	lsls	r2, r2, #1
  2aee90:	0049      	lsls	r1, r1, #1
  2aee92:	5ac9      	ldrh	r1, [r1, r3]
  2aee94:	5ad3      	ldrh	r3, [r2, r3]
  2aee96:	0076      	lsls	r6, r6, #1
  2aee98:	004d      	lsls	r5, r1, #1
  2aee9a:	005f      	lsls	r7, r3, #1
  2aee9c:	18ff      	adds	r7, r7, r3
  2aee9e:	186d      	adds	r5, r5, r1
  2aeea0:	1986      	adds	r6, r0, r6
  2aeea2:	006d      	lsls	r5, r5, #1
  2aeea4:	007f      	lsls	r7, r7, #1
  2aeea6:	19c7      	adds	r7, r0, r7
  2aeea8:	1945      	adds	r5, r0, r5
  2aeeaa:	2302      	movs	r3, #2
  2aeeac:	5ef0      	ldrsh	r0, [r6, r3]
  2aeeae:	0080      	lsls	r0, r0, #2
  2aeeb0:	f7cf ef6e 	blx	27ed90 <_stack+0x1fed90>
  2aeeb4:	4680      	mov	r8, r0
  2aeeb6:	2302      	movs	r3, #2
  2aeeb8:	5ee8      	ldrsh	r0, [r5, r3]
  2aeeba:	0080      	lsls	r0, r0, #2
  2aeebc:	f7cf ef68 	blx	27ed90 <_stack+0x1fed90>
  2aeec0:	1c01      	adds	r1, r0, #0
  2aeec2:	4640      	mov	r0, r8
  2aeec4:	f7d0 e88a 	blx	27efdc <_stack+0x1fefdc>
  2aeec8:	4680      	mov	r8, r0
  2aeeca:	2302      	movs	r3, #2
  2aeecc:	5ef8      	ldrsh	r0, [r7, r3]
  2aeece:	0080      	lsls	r0, r0, #2
  2aeed0:	f7cf ef5e 	blx	27ed90 <_stack+0x1fed90>
  2aeed4:	1c01      	adds	r1, r0, #0
  2aeed6:	4640      	mov	r0, r8
  2aeed8:	f7d0 e880 	blx	27efdc <_stack+0x1fefdc>
  2aeedc:	4924      	ldr	r1, [pc, #144]	(2aef70 <_Z12GetCenterPosii+0x10c>)
  2aeede:	f7d0 e956 	blx	27f18c <_stack+0x1ff18c>
  2aeee2:	4682      	mov	sl, r0
  2aeee4:	2304      	movs	r3, #4
  2aeee6:	5ef0      	ldrsh	r0, [r6, r3]
  2aeee8:	f7cf ef52 	blx	27ed90 <_stack+0x1fed90>
  2aeeec:	4680      	mov	r8, r0
  2aeeee:	2304      	movs	r3, #4
  2aeef0:	5ee8      	ldrsh	r0, [r5, r3]
  2aeef2:	f7cf ef4e 	blx	27ed90 <_stack+0x1fed90>
  2aeef6:	1c01      	adds	r1, r0, #0
  2aeef8:	4640      	mov	r0, r8
  2aeefa:	f7d0 e870 	blx	27efdc <_stack+0x1fefdc>
  2aeefe:	4680      	mov	r8, r0
  2aef00:	2304      	movs	r3, #4
  2aef02:	5ef8      	ldrsh	r0, [r7, r3]
  2aef04:	f7cf ef44 	blx	27ed90 <_stack+0x1fed90>
  2aef08:	1c01      	adds	r1, r0, #0
  2aef0a:	4640      	mov	r0, r8
  2aef0c:	f7d0 e866 	blx	27efdc <_stack+0x1fefdc>
  2aef10:	4917      	ldr	r1, [pc, #92]	(2aef70 <_Z12GetCenterPosii+0x10c>)
  2aef12:	f7d0 e93c 	blx	27f18c <_stack+0x1ff18c>
  2aef16:	4680      	mov	r8, r0
  2aef18:	2300      	movs	r3, #0
  2aef1a:	5ef0      	ldrsh	r0, [r6, r3]
  2aef1c:	0080      	lsls	r0, r0, #2
  2aef1e:	f7cf ef38 	blx	27ed90 <_stack+0x1fed90>
  2aef22:	1c06      	adds	r6, r0, #0
  2aef24:	2300      	movs	r3, #0
  2aef26:	5ee8      	ldrsh	r0, [r5, r3]
  2aef28:	0080      	lsls	r0, r0, #2
  2aef2a:	f7cf ef32 	blx	27ed90 <_stack+0x1fed90>
  2aef2e:	1c01      	adds	r1, r0, #0
  2aef30:	1c30      	adds	r0, r6, #0
  2aef32:	f7d0 e854 	blx	27efdc <_stack+0x1fefdc>
  2aef36:	1c05      	adds	r5, r0, #0
  2aef38:	2300      	movs	r3, #0
  2aef3a:	5ef8      	ldrsh	r0, [r7, r3]
  2aef3c:	0080      	lsls	r0, r0, #2
  2aef3e:	f7cf ef28 	blx	27ed90 <_stack+0x1fed90>
  2aef42:	1c01      	adds	r1, r0, #0
  2aef44:	1c28      	adds	r0, r5, #0
  2aef46:	f7d0 e84a 	blx	27efdc <_stack+0x1fefdc>
  2aef4a:	4909      	ldr	r1, [pc, #36]	(2aef70 <_Z12GetCenterPosii+0x10c>)
  2aef4c:	f7d0 e91e 	blx	27f18c <_stack+0x1ff18c>
  2aef50:	4653      	mov	r3, sl
  2aef52:	6020      	str	r0, [r4, #0]
  2aef54:	6063      	str	r3, [r4, #4]
  2aef56:	4643      	mov	r3, r8
  2aef58:	1c20      	adds	r0, r4, #0
  2aef5a:	60a3      	str	r3, [r4, #8]
  2aef5c:	bc0c      	pop	{r2, r3}
  2aef5e:	4690      	mov	r8, r2
  2aef60:	469a      	mov	sl, r3
  2aef62:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2aef64:	003c4d10 	.word	0x003c4d10
  2aef68:	000024c4 	.word	0x000024c4
  2aef6c:	0000250c 	.word	0x0000250c
  2aef70:	3eaaaaab 	.word	0x3eaaaaab
