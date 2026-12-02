/* _ZN16PhysicAttributes12GetTriCenterEtt
 * PhysicAttributes::GetTriCenter(unsigned short, unsigned short)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67416
 * Address: 0x002aef75  Size: 0x110
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67416
 * Status: analysis listing
 */

002aef74 <_ZN16PhysicAttributes12GetTriCenterEtt>:
  2aef74:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2aef76:	4657      	mov	r7, sl
  2aef78:	4646      	mov	r6, r8
  2aef7a:	b4c0      	push	{r6, r7}
  2aef7c:	4b3d      	ldr	r3, [pc, #244]	(2af074 <_ZN16PhysicAttributes12GetTriCenterEtt+0x100>)
  2aef7e:	1c04      	adds	r4, r0, #0
  2aef80:	4d3d      	ldr	r5, [pc, #244]	(2af078 <_ZN16PhysicAttributes12GetTriCenterEtt+0x104>)
  2aef82:	483e      	ldr	r0, [pc, #248]	(2af07c <_ZN16PhysicAttributes12GetTriCenterEtt+0x108>)
  2aef84:	447b      	add	r3, pc
  2aef86:	0089      	lsls	r1, r1, #2
  2aef88:	5818      	ldr	r0, [r3, r0]
  2aef8a:	595b      	ldr	r3, [r3, r5]
  2aef8c:	6800      	ldr	r0, [r0, #0]
  2aef8e:	681b      	ldr	r3, [r3, #0]
  2aef90:	58cb      	ldr	r3, [r1, r3]
  2aef92:	0051      	lsls	r1, r2, #1
  2aef94:	5ac9      	ldrh	r1, [r1, r3]
  2aef96:	004e      	lsls	r6, r1, #1
  2aef98:	1876      	adds	r6, r6, r1
  2aef9a:	1c51      	adds	r1, r2, #1
  2aef9c:	3202      	adds	r2, #2
  2aef9e:	0052      	lsls	r2, r2, #1
  2aefa0:	0049      	lsls	r1, r1, #1
  2aefa2:	5ac9      	ldrh	r1, [r1, r3]
  2aefa4:	5ad3      	ldrh	r3, [r2, r3]
  2aefa6:	0076      	lsls	r6, r6, #1
  2aefa8:	004d      	lsls	r5, r1, #1
  2aefaa:	005f      	lsls	r7, r3, #1
  2aefac:	18ff      	adds	r7, r7, r3
  2aefae:	186d      	adds	r5, r5, r1
  2aefb0:	1986      	adds	r6, r0, r6
  2aefb2:	006d      	lsls	r5, r5, #1
  2aefb4:	007f      	lsls	r7, r7, #1
  2aefb6:	19c7      	adds	r7, r0, r7
  2aefb8:	1945      	adds	r5, r0, r5
  2aefba:	2302      	movs	r3, #2
  2aefbc:	5ef0      	ldrsh	r0, [r6, r3]
  2aefbe:	0080      	lsls	r0, r0, #2
  2aefc0:	f7cf eee6 	blx	27ed90 <_stack+0x1fed90>
  2aefc4:	4680      	mov	r8, r0
  2aefc6:	2302      	movs	r3, #2
  2aefc8:	5ee8      	ldrsh	r0, [r5, r3]
  2aefca:	0080      	lsls	r0, r0, #2
  2aefcc:	f7cf eee0 	blx	27ed90 <_stack+0x1fed90>
  2aefd0:	1c01      	adds	r1, r0, #0
  2aefd2:	4640      	mov	r0, r8
  2aefd4:	f7d0 e802 	blx	27efdc <_stack+0x1fefdc>
  2aefd8:	4680      	mov	r8, r0
  2aefda:	2302      	movs	r3, #2
  2aefdc:	5ef8      	ldrsh	r0, [r7, r3]
  2aefde:	0080      	lsls	r0, r0, #2
  2aefe0:	f7cf eed6 	blx	27ed90 <_stack+0x1fed90>
  2aefe4:	1c01      	adds	r1, r0, #0
  2aefe6:	4640      	mov	r0, r8
  2aefe8:	f7cf eff8 	blx	27efdc <_stack+0x1fefdc>
  2aefec:	4924      	ldr	r1, [pc, #144]	(2af080 <_ZN16PhysicAttributes12GetTriCenterEtt+0x10c>)
  2aefee:	f7d0 e8ce 	blx	27f18c <_stack+0x1ff18c>
  2aeff2:	4682      	mov	sl, r0
  2aeff4:	2304      	movs	r3, #4
  2aeff6:	5ef0      	ldrsh	r0, [r6, r3]
  2aeff8:	f7cf eeca 	blx	27ed90 <_stack+0x1fed90>
  2aeffc:	4680      	mov	r8, r0
  2aeffe:	2304      	movs	r3, #4
  2af000:	5ee8      	ldrsh	r0, [r5, r3]
  2af002:	f7cf eec6 	blx	27ed90 <_stack+0x1fed90>
  2af006:	1c01      	adds	r1, r0, #0
  2af008:	4640      	mov	r0, r8
  2af00a:	f7cf efe8 	blx	27efdc <_stack+0x1fefdc>
  2af00e:	4680      	mov	r8, r0
  2af010:	2304      	movs	r3, #4
  2af012:	5ef8      	ldrsh	r0, [r7, r3]
  2af014:	f7cf eebc 	blx	27ed90 <_stack+0x1fed90>
  2af018:	1c01      	adds	r1, r0, #0
  2af01a:	4640      	mov	r0, r8
  2af01c:	f7cf efde 	blx	27efdc <_stack+0x1fefdc>
  2af020:	4917      	ldr	r1, [pc, #92]	(2af080 <_ZN16PhysicAttributes12GetTriCenterEtt+0x10c>)
  2af022:	f7d0 e8b4 	blx	27f18c <_stack+0x1ff18c>
  2af026:	4680      	mov	r8, r0
  2af028:	2300      	movs	r3, #0
  2af02a:	5ef0      	ldrsh	r0, [r6, r3]
  2af02c:	0080      	lsls	r0, r0, #2
  2af02e:	f7cf eeb0 	blx	27ed90 <_stack+0x1fed90>
  2af032:	1c06      	adds	r6, r0, #0
  2af034:	2300      	movs	r3, #0
  2af036:	5ee8      	ldrsh	r0, [r5, r3]
  2af038:	0080      	lsls	r0, r0, #2
  2af03a:	f7cf eeaa 	blx	27ed90 <_stack+0x1fed90>
  2af03e:	1c01      	adds	r1, r0, #0
  2af040:	1c30      	adds	r0, r6, #0
  2af042:	f7cf efcc 	blx	27efdc <_stack+0x1fefdc>
  2af046:	1c05      	adds	r5, r0, #0
  2af048:	2300      	movs	r3, #0
  2af04a:	5ef8      	ldrsh	r0, [r7, r3]
  2af04c:	0080      	lsls	r0, r0, #2
  2af04e:	f7cf eea0 	blx	27ed90 <_stack+0x1fed90>
  2af052:	1c01      	adds	r1, r0, #0
  2af054:	1c28      	adds	r0, r5, #0
  2af056:	f7cf efc2 	blx	27efdc <_stack+0x1fefdc>
  2af05a:	4909      	ldr	r1, [pc, #36]	(2af080 <_ZN16PhysicAttributes12GetTriCenterEtt+0x10c>)
  2af05c:	f7d0 e896 	blx	27f18c <_stack+0x1ff18c>
  2af060:	4653      	mov	r3, sl
  2af062:	6020      	str	r0, [r4, #0]
  2af064:	6063      	str	r3, [r4, #4]
  2af066:	4643      	mov	r3, r8
  2af068:	1c20      	adds	r0, r4, #0
  2af06a:	60a3      	str	r3, [r4, #8]
  2af06c:	bc0c      	pop	{r2, r3}
  2af06e:	4690      	mov	r8, r2
  2af070:	469a      	mov	sl, r3
  2af072:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2af074:	003c4c00 	.word	0x003c4c00
  2af078:	000024c4 	.word	0x000024c4
  2af07c:	0000250c 	.word	0x0000250c
  2af080:	3eaaaaab 	.word	0x3eaaaaab
