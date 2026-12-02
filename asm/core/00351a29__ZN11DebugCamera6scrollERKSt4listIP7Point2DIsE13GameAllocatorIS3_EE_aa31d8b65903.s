/* _ZN11DebugCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE
 * DebugCamera::scroll(std::list<Point2D<short>*, GameAllocator<Point2D<short>*> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67951
 * Address: 0x00351a29  Size: 0x1d8
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: DebugCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67951
 * Status: analysis listing
 */

00351a28 <_ZN11DebugCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE>:
  351a28:	b5f0      	push	{r4, r5, r6, r7, lr}
  351a2a:	465f      	mov	r7, fp
  351a2c:	4656      	mov	r6, sl
  351a2e:	464d      	mov	r5, r9
  351a30:	4644      	mov	r4, r8
  351a32:	b4f0      	push	{r4, r5, r6, r7}
  351a34:	680b      	ldr	r3, [r1, #0]
  351a36:	b093      	sub	sp, #76
  351a38:	1c04      	adds	r4, r0, #0
  351a3a:	689b      	ldr	r3, [r3, #8]
  351a3c:	4e6c      	ldr	r6, [pc, #432]	(351bf0 <_ZN11DebugCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1c8>)
  351a3e:	27cc      	movs	r7, #204
  351a40:	2204      	movs	r2, #4
  351a42:	5e99      	ldrsh	r1, [r3, r2]
  351a44:	4d6b      	ldr	r5, [pc, #428]	(351bf4 <_ZN11DebugCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1cc>)
  351a46:	9107      	str	r1, [sp, #28]
  351a48:	2206      	movs	r2, #6
  351a4a:	5e99      	ldrsh	r1, [r3, r2]
  351a4c:	447d      	add	r5, pc
  351a4e:	9106      	str	r1, [sp, #24]
  351a50:	6b83      	ldr	r3, [r0, #56]
  351a52:	9907      	ldr	r1, [sp, #28]
  351a54:	9a06      	ldr	r2, [sp, #24]
  351a56:	1a59      	subs	r1, r3, r1
  351a58:	6bc3      	ldr	r3, [r0, #60]
  351a5a:	468b      	mov	fp, r1
  351a5c:	1a9a      	subs	r2, r3, r2
  351a5e:	4691      	mov	r9, r2
  351a60:	f730 fcd2 	bl	282408 <_ZN11Application11GetInstanceEv>
  351a64:	5983      	ldr	r3, [r0, r6]
  351a66:	691b      	ldr	r3, [r3, #16]
  351a68:	59db      	ldr	r3, [r3, r7]
  351a6a:	3b04      	subs	r3, #4
  351a6c:	681b      	ldr	r3, [r3, #0]
  351a6e:	6a1a      	ldr	r2, [r3, #32]
  351a70:	699b      	ldr	r3, [r3, #24]
  351a72:	1ad3      	subs	r3, r2, r3
  351a74:	469a      	mov	sl, r3
  351a76:	f730 fcc7 	bl	282408 <_ZN11Application11GetInstanceEv>
  351a7a:	5983      	ldr	r3, [r0, r6]
  351a7c:	691b      	ldr	r3, [r3, #16]
  351a7e:	59db      	ldr	r3, [r3, r7]
  351a80:	3b04      	subs	r3, #4
  351a82:	681b      	ldr	r3, [r3, #0]
  351a84:	69df      	ldr	r7, [r3, #28]
  351a86:	695b      	ldr	r3, [r3, #20]
  351a88:	1aff      	subs	r7, r7, r3
  351a8a:	f7ff f9ef 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  351a8e:	f7fe fbf7 	bl	350280 <_ZNK13CameraManager6getFOVEv>
  351a92:	4680      	mov	r8, r0
  351a94:	f7ff f9ea 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  351a98:	f7fe fbf2 	bl	350280 <_ZNK13CameraManager6getFOVEv>
  351a9c:	1c06      	adds	r6, r0, #0
  351a9e:	4650      	mov	r0, sl
  351aa0:	f72d e976 	blx	27ed90 <_stack+0x1fed90>
  351aa4:	1c01      	adds	r1, r0, #0
  351aa6:	1c30      	adds	r0, r6, #0
  351aa8:	f72d eb04 	blx	27f0b4 <_stack+0x1ff0b4>
  351aac:	1c06      	adds	r6, r0, #0
  351aae:	4648      	mov	r0, r9
  351ab0:	f72d e96e 	blx	27ed90 <_stack+0x1fed90>
  351ab4:	1c01      	adds	r1, r0, #0
  351ab6:	1c30      	adds	r0, r6, #0
  351ab8:	f72d eb68 	blx	27f18c <_stack+0x1ff18c>
  351abc:	4b4e      	ldr	r3, [pc, #312]	(351bf8 <_ZN11DebugCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1d0>)
  351abe:	9009      	str	r0, [sp, #36]
  351ac0:	58eb      	ldr	r3, [r5, r3]
  351ac2:	681b      	ldr	r3, [r3, #0]
  351ac4:	1d19      	adds	r1, r3, #4
  351ac6:	685b      	ldr	r3, [r3, #4]
  351ac8:	1c08      	adds	r0, r1, #0
  351aca:	468a      	mov	sl, r1
  351acc:	6f5a      	ldr	r2, [r3, #116]
  351ace:	9208      	str	r2, [sp, #32]
  351ad0:	6e1b      	ldr	r3, [r3, #96]
  351ad2:	4798      	blx	r3
  351ad4:	4681      	mov	r9, r0
  351ad6:	1c38      	adds	r0, r7, #0
  351ad8:	f72d e95a 	blx	27ed90 <_stack+0x1fed90>
  351adc:	1c01      	adds	r1, r0, #0
  351ade:	4640      	mov	r0, r8
  351ae0:	f72d eae8 	blx	27f0b4 <_stack+0x1ff0b4>
  351ae4:	1c05      	adds	r5, r0, #0
  351ae6:	4658      	mov	r0, fp
  351ae8:	f72d e952 	blx	27ed90 <_stack+0x1fed90>
  351aec:	1c01      	adds	r1, r0, #0
  351aee:	1c28      	adds	r0, r5, #0
  351af0:	f72d eb4c 	blx	27f18c <_stack+0x1ff18c>
  351af4:	4941      	ldr	r1, [pc, #260]	(351bfc <_ZN11DebugCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1d4>)
  351af6:	f72d eb4a 	blx	27f18c <_stack+0x1ff18c>
  351afa:	f72d e8f0 	blx	27ecdc <_stack+0x1fecdc>
  351afe:	4b39      	ldr	r3, [pc, #228]	(351be4 <_ZN11DebugCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1bc>)
  351b00:	4a37      	ldr	r2, [pc, #220]	(351be0 <_ZN11DebugCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1b8>)
  351b02:	f72d e9d6 	blx	27eeb0 <_stack+0x1feeb0>
  351b06:	1c05      	adds	r5, r0, #0
  351b08:	1c0e      	adds	r6, r1, #0
  351b0a:	f72c ed6a 	blx	27e5e0 <_stack+0x1fe5e0>
  351b0e:	9004      	str	r0, [sp, #16]
  351b10:	9105      	str	r1, [sp, #20]
  351b12:	1c28      	adds	r0, r5, #0
  351b14:	1c31      	adds	r1, r6, #0
  351b16:	f72c eddc 	blx	27e6d0 <_stack+0x1fe6d0>
  351b1a:	4a33      	ldr	r2, [pc, #204]	(351be8 <_ZN11DebugCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1c0>)
  351b1c:	4b33      	ldr	r3, [pc, #204]	(351bec <_ZN11DebugCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1c4>)
  351b1e:	9002      	str	r0, [sp, #8]
  351b20:	9103      	str	r1, [sp, #12]
  351b22:	f72d e9c6 	blx	27eeb0 <_stack+0x1feeb0>
  351b26:	4a30      	ldr	r2, [pc, #192]	(351be8 <_ZN11DebugCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1c0>)
  351b28:	4b30      	ldr	r3, [pc, #192]	(351bec <_ZN11DebugCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1c4>)
  351b2a:	1c0f      	adds	r7, r1, #0
  351b2c:	1c06      	adds	r6, r0, #0
  351b2e:	9804      	ldr	r0, [sp, #16]
  351b30:	9905      	ldr	r1, [sp, #20]
  351b32:	f72d e9be 	blx	27eeb0 <_stack+0x1feeb0>
  351b36:	9000      	str	r0, [sp, #0]
  351b38:	9101      	str	r1, [sp, #4]
  351b3a:	9a00      	ldr	r2, [sp, #0]
  351b3c:	9b01      	ldr	r3, [sp, #4]
  351b3e:	1c39      	adds	r1, r7, #0
  351b40:	1c30      	adds	r0, r6, #0
  351b42:	f72c ef6a 	blx	27ea18 <_stack+0x1fea18>
  351b46:	f72d e82e 	blx	27eba4 <_stack+0x1feba4>
  351b4a:	9a00      	ldr	r2, [sp, #0]
  351b4c:	9b01      	ldr	r3, [sp, #4]
  351b4e:	900e      	str	r0, [sp, #56]
  351b50:	1c39      	adds	r1, r7, #0
  351b52:	1c30      	adds	r0, r6, #0
  351b54:	f72d ea06 	blx	27ef64 <_stack+0x1fef64>
  351b58:	f72d e824 	blx	27eba4 <_stack+0x1feba4>
  351b5c:	4a22      	ldr	r2, [pc, #136]	(351be8 <_ZN11DebugCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1c0>)
  351b5e:	4b23      	ldr	r3, [pc, #140]	(351bec <_ZN11DebugCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1c4>)
  351b60:	ad0e      	add	r5, sp, #56
  351b62:	6068      	str	r0, [r5, #4]
  351b64:	1c39      	adds	r1, r7, #0
  351b66:	1c30      	adds	r0, r6, #0
  351b68:	f72d e9a2 	blx	27eeb0 <_stack+0x1feeb0>
  351b6c:	1c02      	adds	r2, r0, #0
  351b6e:	1c0b      	adds	r3, r1, #0
  351b70:	9804      	ldr	r0, [sp, #16]
  351b72:	9905      	ldr	r1, [sp, #20]
  351b74:	f72c ef50 	blx	27ea18 <_stack+0x1fea18>
  351b78:	f72d e814 	blx	27eba4 <_stack+0x1feba4>
  351b7c:	4a1a      	ldr	r2, [pc, #104]	(351be8 <_ZN11DebugCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1c0>)
  351b7e:	4b1b      	ldr	r3, [pc, #108]	(351bec <_ZN11DebugCamera6scrollERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x1c4>)
  351b80:	60a8      	str	r0, [r5, #8]
  351b82:	9800      	ldr	r0, [sp, #0]
  351b84:	9901      	ldr	r1, [sp, #4]
  351b86:	f72d e994 	blx	27eeb0 <_stack+0x1feeb0>
  351b8a:	1c0b      	adds	r3, r1, #0
  351b8c:	1c02      	adds	r2, r0, #0
  351b8e:	9802      	ldr	r0, [sp, #8]
  351b90:	9903      	ldr	r1, [sp, #12]
  351b92:	f72d e9e8 	blx	27ef64 <_stack+0x1fef64>
  351b96:	f72d e806 	blx	27eba4 <_stack+0x1feba4>
  351b9a:	ae0a      	add	r6, sp, #40
  351b9c:	60e8      	str	r0, [r5, #12]
  351b9e:	1c28      	adds	r0, r5, #0
  351ba0:	f73e f91a 	bl	28fdd8 <_ZN6glitch4core10quaternion9normalizeEv>
  351ba4:	1c2a      	adds	r2, r5, #0
  351ba6:	1c30      	adds	r0, r6, #0
  351ba8:	4649      	mov	r1, r9
  351baa:	f7ba f939 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  351bae:	4650      	mov	r0, sl
  351bb0:	1c31      	adds	r1, r6, #0
  351bb2:	9b08      	ldr	r3, [sp, #32]
  351bb4:	4798      	blx	r3
  351bb6:	9a09      	ldr	r2, [sp, #36]
  351bb8:	2380      	movs	r3, #128
  351bba:	061b      	lsls	r3, r3, #24
  351bbc:	18d1      	adds	r1, r2, r3
  351bbe:	1c20      	adds	r0, r4, #0
  351bc0:	f7ff fcc4 	bl	35154c <_ZN11DebugCamera16incVerticalAngleEf>
  351bc4:	9907      	ldr	r1, [sp, #28]
  351bc6:	9a06      	ldr	r2, [sp, #24]
  351bc8:	b013      	add	sp, #76
  351bca:	63a1      	str	r1, [r4, #56]
  351bcc:	63e2      	str	r2, [r4, #60]
  351bce:	bc3c      	pop	{r2, r3, r4, r5}
  351bd0:	4690      	mov	r8, r2
  351bd2:	4699      	mov	r9, r3
  351bd4:	46a2      	mov	sl, r4
  351bd6:	46ab      	mov	fp, r5
  351bd8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  351bda:	46c0      	nop			(mov r8, r8)
  351bdc:	46c0      	nop			(mov r8, r8)
  351bde:	46c0      	nop			(mov r8, r8)
  351be0:	00000000 	.word	0x00000000
  351be4:	3fe00000 	.word	0x3fe00000
  351be8:	00000000 	.word	0x00000000
  351bec:	00000000 	.word	0x00000000
  351bf0:	000179bc 	.word	0x000179bc
  351bf4:	00322138 	.word	0x00322138
  351bf8:	00002844 	.word	0x00002844
  351bfc:	bc8efa35 	.word	0xbc8efa35
