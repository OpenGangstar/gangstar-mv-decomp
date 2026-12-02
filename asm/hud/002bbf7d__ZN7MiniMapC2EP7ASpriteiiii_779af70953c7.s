/* _ZN7MiniMapC2EP7ASpriteiiii
 * MiniMap::MiniMap(ASprite*, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49471
 * Address: 0x002bbf7d  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49471
 * Status: analysis listing
 */

002bbf7c <_ZN7MiniMapC2EP7ASpriteiiii>:
  2bbf7c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bbf7e:	b083      	sub	sp, #12
  2bbf80:	1c1f      	adds	r7, r3, #0
  2bbf82:	2301      	movs	r3, #1
  2bbf84:	9300      	str	r3, [sp, #0]
  2bbf86:	4d2a      	ldr	r5, [pc, #168]	(2bc030 <_ZN7MiniMapC2EP7ASpriteiiii+0xb4>)
  2bbf88:	2309      	movs	r3, #9
  2bbf8a:	1c04      	adds	r4, r0, #0
  2bbf8c:	1c0e      	adds	r6, r1, #0
  2bbf8e:	f003 fe6b 	bl	2bfc68 <_ZN13VirtualButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2bbf92:	4b28      	ldr	r3, [pc, #160]	(2bc034 <_ZN7MiniMapC2EP7ASpriteiiii+0xb8>)
  2bbf94:	447d      	add	r5, pc
  2bbf96:	58eb      	ldr	r3, [r5, r3]
  2bbf98:	1c1a      	adds	r2, r3, #0
  2bbf9a:	3208      	adds	r2, #8
  2bbf9c:	6022      	str	r2, [r4, #0]
  2bbf9e:	324c      	adds	r2, #76
  2bbfa0:	6062      	str	r2, [r4, #4]
  2bbfa2:	1c22      	adds	r2, r4, #0
  2bbfa4:	325c      	adds	r2, #92
  2bbfa6:	65e2      	str	r2, [r4, #92]
  2bbfa8:	6622      	str	r2, [r4, #96]
  2bbfaa:	2204      	movs	r2, #4
  2bbfac:	66a2      	str	r2, [r4, #104]
  2bbfae:	22fe      	movs	r2, #254
  2bbfb0:	0592      	lsls	r2, r2, #22
  2bbfb2:	66e2      	str	r2, [r4, #108]
  2bbfb4:	3370      	adds	r3, #112
  2bbfb6:	4a20      	ldr	r2, [pc, #128]	(2bc038 <_ZN7MiniMapC2EP7ASpriteiiii+0xbc>)
  2bbfb8:	60a3      	str	r3, [r4, #8]
  2bbfba:	2300      	movs	r3, #0
  2bbfbc:	6663      	str	r3, [r4, #100]
  2bbfbe:	6723      	str	r3, [r4, #112]
  2bbfc0:	6763      	str	r3, [r4, #116]
  2bbfc2:	67a3      	str	r3, [r4, #120]
  2bbfc4:	67e3      	str	r3, [r4, #124]
  2bbfc6:	2380      	movs	r3, #128
  2bbfc8:	50e2      	str	r2, [r4, r3]
  2bbfca:	4a1c      	ldr	r2, [pc, #112]	(2bc03c <_ZN7MiniMapC2EP7ASpriteiiii+0xc0>)
  2bbfcc:	2384      	movs	r3, #132
  2bbfce:	50e2      	str	r2, [r4, r3]
  2bbfd0:	4a1b      	ldr	r2, [pc, #108]	(2bc040 <_ZN7MiniMapC2EP7ASpriteiiii+0xc4>)
  2bbfd2:	2388      	movs	r3, #136
  2bbfd4:	50e2      	str	r2, [r4, r3]
  2bbfd6:	22ff      	movs	r2, #255
  2bbfd8:	0592      	lsls	r2, r2, #22
  2bbfda:	238c      	movs	r3, #140
  2bbfdc:	50e2      	str	r2, [r4, r3]
  2bbfde:	9a09      	ldr	r2, [sp, #36]
  2bbfe0:	2390      	movs	r3, #144
  2bbfe2:	50e2      	str	r2, [r4, r3]
  2bbfe4:	f7ff fd54 	bl	2bba90 <_ZN12TargetMarker11getInstanceEv>
  2bbfe8:	1c3a      	adds	r2, r7, #0
  2bbfea:	9b08      	ldr	r3, [sp, #32]
  2bbfec:	1c31      	adds	r1, r6, #0
  2bbfee:	f003 f831 	bl	2bf054 <_ZN12TargetMarker4initEP7ASpriteii>
  2bbff2:	6ea0      	ldr	r0, [r4, #104]
  2bbff4:	f7c2 eecc 	blx	27ed90 <_stack+0x1fed90>
  2bbff8:	6921      	ldr	r1, [r4, #16]
  2bbffa:	1c05      	adds	r5, r0, #0
  2bbffc:	f7c2 efee 	blx	27efdc <_stack+0x1fefdc>
  2bc000:	6967      	ldr	r7, [r4, #20]
  2bc002:	1c06      	adds	r6, r0, #0
  2bc004:	1c28      	adds	r0, r5, #0
  2bc006:	1c39      	adds	r1, r7, #0
  2bc008:	f7c2 efe8 	blx	27efdc <_stack+0x1fefdc>
  2bc00c:	69a3      	ldr	r3, [r4, #24]
  2bc00e:	1c29      	adds	r1, r5, #0
  2bc010:	6126      	str	r6, [r4, #16]
  2bc012:	6160      	str	r0, [r4, #20]
  2bc014:	1c18      	adds	r0, r3, #0
  2bc016:	f7c2 ec46 	blx	27e8a4 <_stack+0x1fe8a4>
  2bc01a:	69e7      	ldr	r7, [r4, #28]
  2bc01c:	61a0      	str	r0, [r4, #24]
  2bc01e:	1c29      	adds	r1, r5, #0
  2bc020:	1c38      	adds	r0, r7, #0
  2bc022:	f7c2 ec40 	blx	27e8a4 <_stack+0x1fe8a4>
  2bc026:	b003      	add	sp, #12
  2bc028:	61e0      	str	r0, [r4, #28]
  2bc02a:	1c20      	adds	r0, r4, #0
  2bc02c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bc02e:	46c0      	nop			(mov r8, r8)
  2bc030:	003b7bf0 	.word	0x003b7bf0
  2bc034:	00000c94 	.word	0x00000c94
  2bc038:	41a00000 	.word	0x41a00000
  2bc03c:	42c80000 	.word	0x42c80000
  2bc040:	3f666666 	.word	0x3f666666
