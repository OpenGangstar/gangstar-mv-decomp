/* _ZN7MiniMapC1EP7ASpriteiiii
 * MiniMap::MiniMap(ASprite*, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52272
 * Address: 0x002bbeb5  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52272
 * Status: analysis listing
 */

002bbeb4 <_ZN7MiniMapC1EP7ASpriteiiii>:
  2bbeb4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bbeb6:	b083      	sub	sp, #12
  2bbeb8:	1c1f      	adds	r7, r3, #0
  2bbeba:	2301      	movs	r3, #1
  2bbebc:	9300      	str	r3, [sp, #0]
  2bbebe:	4d2a      	ldr	r5, [pc, #168]	(2bbf68 <_ZN7MiniMapC1EP7ASpriteiiii+0xb4>)
  2bbec0:	2309      	movs	r3, #9
  2bbec2:	1c04      	adds	r4, r0, #0
  2bbec4:	1c0e      	adds	r6, r1, #0
  2bbec6:	f003 fecf 	bl	2bfc68 <_ZN13VirtualButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2bbeca:	4b28      	ldr	r3, [pc, #160]	(2bbf6c <_ZN7MiniMapC1EP7ASpriteiiii+0xb8>)
  2bbecc:	447d      	add	r5, pc
  2bbece:	58eb      	ldr	r3, [r5, r3]
  2bbed0:	1c1a      	adds	r2, r3, #0
  2bbed2:	3208      	adds	r2, #8
  2bbed4:	6022      	str	r2, [r4, #0]
  2bbed6:	324c      	adds	r2, #76
  2bbed8:	6062      	str	r2, [r4, #4]
  2bbeda:	1c22      	adds	r2, r4, #0
  2bbedc:	325c      	adds	r2, #92
  2bbede:	65e2      	str	r2, [r4, #92]
  2bbee0:	6622      	str	r2, [r4, #96]
  2bbee2:	2204      	movs	r2, #4
  2bbee4:	66a2      	str	r2, [r4, #104]
  2bbee6:	22fe      	movs	r2, #254
  2bbee8:	0592      	lsls	r2, r2, #22
  2bbeea:	66e2      	str	r2, [r4, #108]
  2bbeec:	3370      	adds	r3, #112
  2bbeee:	4a20      	ldr	r2, [pc, #128]	(2bbf70 <_ZN7MiniMapC1EP7ASpriteiiii+0xbc>)
  2bbef0:	60a3      	str	r3, [r4, #8]
  2bbef2:	2300      	movs	r3, #0
  2bbef4:	6663      	str	r3, [r4, #100]
  2bbef6:	6723      	str	r3, [r4, #112]
  2bbef8:	6763      	str	r3, [r4, #116]
  2bbefa:	67a3      	str	r3, [r4, #120]
  2bbefc:	67e3      	str	r3, [r4, #124]
  2bbefe:	2380      	movs	r3, #128
  2bbf00:	50e2      	str	r2, [r4, r3]
  2bbf02:	4a1c      	ldr	r2, [pc, #112]	(2bbf74 <_ZN7MiniMapC1EP7ASpriteiiii+0xc0>)
  2bbf04:	2384      	movs	r3, #132
  2bbf06:	50e2      	str	r2, [r4, r3]
  2bbf08:	4a1b      	ldr	r2, [pc, #108]	(2bbf78 <_ZN7MiniMapC1EP7ASpriteiiii+0xc4>)
  2bbf0a:	2388      	movs	r3, #136
  2bbf0c:	50e2      	str	r2, [r4, r3]
  2bbf0e:	22ff      	movs	r2, #255
  2bbf10:	0592      	lsls	r2, r2, #22
  2bbf12:	238c      	movs	r3, #140
  2bbf14:	50e2      	str	r2, [r4, r3]
  2bbf16:	9a09      	ldr	r2, [sp, #36]
  2bbf18:	2390      	movs	r3, #144
  2bbf1a:	50e2      	str	r2, [r4, r3]
  2bbf1c:	f7ff fdb8 	bl	2bba90 <_ZN12TargetMarker11getInstanceEv>
  2bbf20:	1c3a      	adds	r2, r7, #0
  2bbf22:	9b08      	ldr	r3, [sp, #32]
  2bbf24:	1c31      	adds	r1, r6, #0
  2bbf26:	f003 f895 	bl	2bf054 <_ZN12TargetMarker4initEP7ASpriteii>
  2bbf2a:	6ea0      	ldr	r0, [r4, #104]
  2bbf2c:	f7c2 ef30 	blx	27ed90 <_stack+0x1fed90>
  2bbf30:	6921      	ldr	r1, [r4, #16]
  2bbf32:	1c05      	adds	r5, r0, #0
  2bbf34:	f7c3 e852 	blx	27efdc <_stack+0x1fefdc>
  2bbf38:	6967      	ldr	r7, [r4, #20]
  2bbf3a:	1c06      	adds	r6, r0, #0
  2bbf3c:	1c28      	adds	r0, r5, #0
  2bbf3e:	1c39      	adds	r1, r7, #0
  2bbf40:	f7c3 e84c 	blx	27efdc <_stack+0x1fefdc>
  2bbf44:	69a3      	ldr	r3, [r4, #24]
  2bbf46:	1c29      	adds	r1, r5, #0
  2bbf48:	6126      	str	r6, [r4, #16]
  2bbf4a:	6160      	str	r0, [r4, #20]
  2bbf4c:	1c18      	adds	r0, r3, #0
  2bbf4e:	f7c2 ecaa 	blx	27e8a4 <_stack+0x1fe8a4>
  2bbf52:	69e7      	ldr	r7, [r4, #28]
  2bbf54:	61a0      	str	r0, [r4, #24]
  2bbf56:	1c29      	adds	r1, r5, #0
  2bbf58:	1c38      	adds	r0, r7, #0
  2bbf5a:	f7c2 eca4 	blx	27e8a4 <_stack+0x1fe8a4>
  2bbf5e:	b003      	add	sp, #12
  2bbf60:	61e0      	str	r0, [r4, #28]
  2bbf62:	1c20      	adds	r0, r4, #0
  2bbf64:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bbf66:	46c0      	nop			(mov r8, r8)
  2bbf68:	003b7cb8 	.word	0x003b7cb8
  2bbf6c:	00000c94 	.word	0x00000c94
  2bbf70:	41a00000 	.word	0x41a00000
  2bbf74:	42c80000 	.word	0x42c80000
  2bbf78:	3f666666 	.word	0x3f666666
