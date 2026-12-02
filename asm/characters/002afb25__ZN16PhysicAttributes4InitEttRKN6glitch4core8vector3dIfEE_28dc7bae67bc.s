/* _ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE
 * PhysicAttributes::Init(unsigned short, unsigned short, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50213
 * Address: 0x002afb25  Size: 0x214
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50213
 * Status: analysis listing
 */

002afb24 <_ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE>:
  2afb24:	b5f0      	push	{r4, r5, r6, r7, lr}
  2afb26:	465f      	mov	r7, fp
  2afb28:	4656      	mov	r6, sl
  2afb2a:	464d      	mov	r5, r9
  2afb2c:	4644      	mov	r4, r8
  2afb2e:	b4f0      	push	{r4, r5, r6, r7}
  2afb30:	1c1d      	adds	r5, r3, #0
  2afb32:	6b03      	ldr	r3, [r0, #48]
  2afb34:	4e7d      	ldr	r6, [pc, #500]	(2afd2c <_ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE+0x208>)
  2afb36:	1c04      	adds	r4, r0, #0
  2afb38:	8019      	strh	r1, [r3, #0]
  2afb3a:	6b03      	ldr	r3, [r0, #48]
  2afb3c:	447e      	add	r6, pc
  2afb3e:	b089      	sub	sp, #36
  2afb40:	805a      	strh	r2, [r3, #2]
  2afb42:	4b7b      	ldr	r3, [pc, #492]	(2afd30 <_ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE+0x20c>)
  2afb44:	6b00      	ldr	r0, [r0, #48]
  2afb46:	58f7      	ldr	r7, [r6, r3]
  2afb48:	4b7a      	ldr	r3, [pc, #488]	(2afd34 <_ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE+0x210>)
  2afb4a:	8801      	ldrh	r1, [r0, #0]
  2afb4c:	8842      	ldrh	r2, [r0, #2]
  2afb4e:	58f6      	ldr	r6, [r6, r3]
  2afb50:	0089      	lsls	r1, r1, #2
  2afb52:	0052      	lsls	r2, r2, #1
  2afb54:	6833      	ldr	r3, [r6, #0]
  2afb56:	4680      	mov	r8, r0
  2afb58:	58cb      	ldr	r3, [r1, r3]
  2afb5a:	5ad3      	ldrh	r3, [r2, r3]
  2afb5c:	005a      	lsls	r2, r3, #1
  2afb5e:	18d3      	adds	r3, r2, r3
  2afb60:	683a      	ldr	r2, [r7, #0]
  2afb62:	005b      	lsls	r3, r3, #1
  2afb64:	18d2      	adds	r2, r2, r3
  2afb66:	2302      	movs	r3, #2
  2afb68:	5ed0      	ldrsh	r0, [r2, r3]
  2afb6a:	4692      	mov	sl, r2
  2afb6c:	0080      	lsls	r0, r0, #2
  2afb6e:	f7cf e910 	blx	27ed90 <_stack+0x1fed90>
  2afb72:	4652      	mov	r2, sl
  2afb74:	4681      	mov	r9, r0
  2afb76:	2304      	movs	r3, #4
  2afb78:	5ed0      	ldrsh	r0, [r2, r3]
  2afb7a:	f7cf e90a 	blx	27ed90 <_stack+0x1fed90>
  2afb7e:	4652      	mov	r2, sl
  2afb80:	4683      	mov	fp, r0
  2afb82:	2300      	movs	r3, #0
  2afb84:	5ed0      	ldrsh	r0, [r2, r3]
  2afb86:	0080      	lsls	r0, r0, #2
  2afb88:	f7cf e902 	blx	27ed90 <_stack+0x1fed90>
  2afb8c:	4642      	mov	r2, r8
  2afb8e:	6050      	str	r0, [r2, #4]
  2afb90:	464b      	mov	r3, r9
  2afb92:	4658      	mov	r0, fp
  2afb94:	60d0      	str	r0, [r2, #12]
  2afb96:	6093      	str	r3, [r2, #8]
  2afb98:	6b22      	ldr	r2, [r4, #48]
  2afb9a:	6833      	ldr	r3, [r6, #0]
  2afb9c:	8811      	ldrh	r1, [r2, #0]
  2afb9e:	4690      	mov	r8, r2
  2afba0:	8852      	ldrh	r2, [r2, #2]
  2afba2:	0089      	lsls	r1, r1, #2
  2afba4:	58cb      	ldr	r3, [r1, r3]
  2afba6:	3201      	adds	r2, #1
  2afba8:	0052      	lsls	r2, r2, #1
  2afbaa:	5ad3      	ldrh	r3, [r2, r3]
  2afbac:	005a      	lsls	r2, r3, #1
  2afbae:	18d3      	adds	r3, r2, r3
  2afbb0:	683a      	ldr	r2, [r7, #0]
  2afbb2:	005b      	lsls	r3, r3, #1
  2afbb4:	18d2      	adds	r2, r2, r3
  2afbb6:	2302      	movs	r3, #2
  2afbb8:	5ed0      	ldrsh	r0, [r2, r3]
  2afbba:	4692      	mov	sl, r2
  2afbbc:	0080      	lsls	r0, r0, #2
  2afbbe:	f7cf e8e8 	blx	27ed90 <_stack+0x1fed90>
  2afbc2:	4652      	mov	r2, sl
  2afbc4:	4681      	mov	r9, r0
  2afbc6:	2304      	movs	r3, #4
  2afbc8:	5ed0      	ldrsh	r0, [r2, r3]
  2afbca:	f7cf e8e2 	blx	27ed90 <_stack+0x1fed90>
  2afbce:	4652      	mov	r2, sl
  2afbd0:	4683      	mov	fp, r0
  2afbd2:	2300      	movs	r3, #0
  2afbd4:	5ed0      	ldrsh	r0, [r2, r3]
  2afbd6:	0080      	lsls	r0, r0, #2
  2afbd8:	f7cf e8da 	blx	27ed90 <_stack+0x1fed90>
  2afbdc:	4642      	mov	r2, r8
  2afbde:	6110      	str	r0, [r2, #16]
  2afbe0:	464b      	mov	r3, r9
  2afbe2:	4658      	mov	r0, fp
  2afbe4:	6153      	str	r3, [r2, #20]
  2afbe6:	6190      	str	r0, [r2, #24]
  2afbe8:	6b22      	ldr	r2, [r4, #48]
  2afbea:	6833      	ldr	r3, [r6, #0]
  2afbec:	8811      	ldrh	r1, [r2, #0]
  2afbee:	4690      	mov	r8, r2
  2afbf0:	8852      	ldrh	r2, [r2, #2]
  2afbf2:	0089      	lsls	r1, r1, #2
  2afbf4:	58cb      	ldr	r3, [r1, r3]
  2afbf6:	3202      	adds	r2, #2
  2afbf8:	0052      	lsls	r2, r2, #1
  2afbfa:	5ad3      	ldrh	r3, [r2, r3]
  2afbfc:	005e      	lsls	r6, r3, #1
  2afbfe:	18f3      	adds	r3, r6, r3
  2afc00:	683e      	ldr	r6, [r7, #0]
  2afc02:	005b      	lsls	r3, r3, #1
  2afc04:	18f6      	adds	r6, r6, r3
  2afc06:	2302      	movs	r3, #2
  2afc08:	5ef0      	ldrsh	r0, [r6, r3]
  2afc0a:	0080      	lsls	r0, r0, #2
  2afc0c:	f7cf e8c0 	blx	27ed90 <_stack+0x1fed90>
  2afc10:	1c07      	adds	r7, r0, #0
  2afc12:	2204      	movs	r2, #4
  2afc14:	5eb0      	ldrsh	r0, [r6, r2]
  2afc16:	f7cf e8bc 	blx	27ed90 <_stack+0x1fed90>
  2afc1a:	4682      	mov	sl, r0
  2afc1c:	2300      	movs	r3, #0
  2afc1e:	5ef0      	ldrsh	r0, [r6, r3]
  2afc20:	0080      	lsls	r0, r0, #2
  2afc22:	f7cf e8b6 	blx	27ed90 <_stack+0x1fed90>
  2afc26:	4642      	mov	r2, r8
  2afc28:	4653      	mov	r3, sl
  2afc2a:	61d0      	str	r0, [r2, #28]
  2afc2c:	6217      	str	r7, [r2, #32]
  2afc2e:	6253      	str	r3, [r2, #36]
  2afc30:	6b26      	ldr	r6, [r4, #48]
  2afc32:	6937      	ldr	r7, [r6, #16]
  2afc34:	6870      	ldr	r0, [r6, #4]
  2afc36:	1c39      	adds	r1, r7, #0
  2afc38:	f7ce ee34 	blx	27e8a4 <_stack+0x1fe8a4>
  2afc3c:	4681      	mov	r9, r0
  2afc3e:	6970      	ldr	r0, [r6, #20]
  2afc40:	4682      	mov	sl, r0
  2afc42:	4651      	mov	r1, sl
  2afc44:	68b0      	ldr	r0, [r6, #8]
  2afc46:	f7ce ee2e 	blx	27e8a4 <_stack+0x1fe8a4>
  2afc4a:	9002      	str	r0, [sp, #8]
  2afc4c:	69b1      	ldr	r1, [r6, #24]
  2afc4e:	68f0      	ldr	r0, [r6, #12]
  2afc50:	f7ce ee28 	blx	27e8a4 <_stack+0x1fe8a4>
  2afc54:	1c39      	adds	r1, r7, #0
  2afc56:	4680      	mov	r8, r0
  2afc58:	69f0      	ldr	r0, [r6, #28]
  2afc5a:	f7ce ee24 	blx	27e8a4 <_stack+0x1fe8a4>
  2afc5e:	9003      	str	r0, [sp, #12]
  2afc60:	6a30      	ldr	r0, [r6, #32]
  2afc62:	4651      	mov	r1, sl
  2afc64:	f7ce ee1e 	blx	27e8a4 <_stack+0x1fe8a4>
  2afc68:	69b1      	ldr	r1, [r6, #24]
  2afc6a:	4683      	mov	fp, r0
  2afc6c:	6a70      	ldr	r0, [r6, #36]
  2afc6e:	f7ce ee1a 	blx	27e8a4 <_stack+0x1fe8a4>
  2afc72:	9a02      	ldr	r2, [sp, #8]
  2afc74:	2380      	movs	r3, #128
  2afc76:	061b      	lsls	r3, r3, #24
  2afc78:	18d1      	adds	r1, r2, r3
  2afc7a:	4682      	mov	sl, r0
  2afc7c:	f7cf ea86 	blx	27f18c <_stack+0x1ff18c>
  2afc80:	4659      	mov	r1, fp
  2afc82:	9001      	str	r0, [sp, #4]
  2afc84:	4640      	mov	r0, r8
  2afc86:	f7cf ea82 	blx	27f18c <_stack+0x1ff18c>
  2afc8a:	1c01      	adds	r1, r0, #0
  2afc8c:	9801      	ldr	r0, [sp, #4]
  2afc8e:	f7cf e9a6 	blx	27efdc <_stack+0x1fefdc>
  2afc92:	9005      	str	r0, [sp, #20]
  2afc94:	2080      	movs	r0, #128
  2afc96:	0600      	lsls	r0, r0, #24
  2afc98:	1c01      	adds	r1, r0, #0
  2afc9a:	4441      	add	r1, r8
  2afc9c:	9803      	ldr	r0, [sp, #12]
  2afc9e:	f7cf ea76 	blx	27f18c <_stack+0x1ff18c>
  2afca2:	4651      	mov	r1, sl
  2afca4:	4680      	mov	r8, r0
  2afca6:	4648      	mov	r0, r9
  2afca8:	f7cf ea70 	blx	27f18c <_stack+0x1ff18c>
  2afcac:	1c01      	adds	r1, r0, #0
  2afcae:	4640      	mov	r0, r8
  2afcb0:	f7cf e994 	blx	27efdc <_stack+0x1fefdc>
  2afcb4:	2280      	movs	r2, #128
  2afcb6:	0612      	lsls	r2, r2, #24
  2afcb8:	af05      	add	r7, sp, #20
  2afcba:	1c11      	adds	r1, r2, #0
  2afcbc:	6078      	str	r0, [r7, #4]
  2afcbe:	4449      	add	r1, r9
  2afcc0:	4658      	mov	r0, fp
  2afcc2:	f7cf ea64 	blx	27f18c <_stack+0x1ff18c>
  2afcc6:	9903      	ldr	r1, [sp, #12]
  2afcc8:	4680      	mov	r8, r0
  2afcca:	9802      	ldr	r0, [sp, #8]
  2afccc:	f7cf ea5e 	blx	27f18c <_stack+0x1ff18c>
  2afcd0:	1c01      	adds	r1, r0, #0
  2afcd2:	4640      	mov	r0, r8
  2afcd4:	f7cf e982 	blx	27efdc <_stack+0x1fefdc>
  2afcd8:	60b8      	str	r0, [r7, #8]
  2afcda:	1c38      	adds	r0, r7, #0
  2afcdc:	f7e0 f8cc 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2afce0:	6803      	ldr	r3, [r0, #0]
  2afce2:	2100      	movs	r1, #0
  2afce4:	62b3      	str	r3, [r6, #40]
  2afce6:	6843      	ldr	r3, [r0, #4]
  2afce8:	682a      	ldr	r2, [r5, #0]
  2afcea:	62f3      	str	r3, [r6, #44]
  2afcec:	6883      	ldr	r3, [r0, #8]
  2afcee:	1c20      	adds	r0, r4, #0
  2afcf0:	6333      	str	r3, [r6, #48]
  2afcf2:	6b23      	ldr	r3, [r4, #48]
  2afcf4:	639a      	str	r2, [r3, #56]
  2afcf6:	686a      	ldr	r2, [r5, #4]
  2afcf8:	63da      	str	r2, [r3, #60]
  2afcfa:	68aa      	ldr	r2, [r5, #8]
  2afcfc:	641a      	str	r2, [r3, #64]
  2afcfe:	6b23      	ldr	r3, [r4, #48]
  2afd00:	682a      	ldr	r2, [r5, #0]
  2afd02:	645a      	str	r2, [r3, #68]
  2afd04:	686a      	ldr	r2, [r5, #4]
  2afd06:	649a      	str	r2, [r3, #72]
  2afd08:	68aa      	ldr	r2, [r5, #8]
  2afd0a:	64da      	str	r2, [r3, #76]
  2afd0c:	f7fd fa9a 	bl	2ad244 <_ZN16PhysicAttributes21UpdateEdgesCollisionsEi>
  2afd10:	1c20      	adds	r0, r4, #0
  2afd12:	f7f3 fc5f 	bl	2a35d4 <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  2afd16:	2301      	movs	r3, #1
  2afd18:	425b      	negs	r3, r3
  2afd1a:	b009      	add	sp, #36
  2afd1c:	63a3      	str	r3, [r4, #56]
  2afd1e:	bc3c      	pop	{r2, r3, r4, r5}
  2afd20:	4690      	mov	r8, r2
  2afd22:	4699      	mov	r9, r3
  2afd24:	46a2      	mov	sl, r4
  2afd26:	46ab      	mov	fp, r5
  2afd28:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2afd2a:	46c0      	nop			(mov r8, r8)
  2afd2c:	003c4048 	.word	0x003c4048
  2afd30:	0000250c 	.word	0x0000250c
  2afd34:	000024c4 	.word	0x000024c4
