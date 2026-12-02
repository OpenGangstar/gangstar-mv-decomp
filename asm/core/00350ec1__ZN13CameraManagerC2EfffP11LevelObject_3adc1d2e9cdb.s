/* _ZN13CameraManagerC2EfffP11LevelObject
 * CameraManager::CameraManager(float, float, float, LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58363
 * Address: 0x00350ec1  Size: 0x158
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58363
 * Status: analysis listing
 */

00350ec0 <_ZN13CameraManagerC2EfffP11LevelObject>:
  350ec0:	b5f0      	push	{r4, r5, r6, r7, lr}
  350ec2:	465f      	mov	r7, fp
  350ec4:	4656      	mov	r6, sl
  350ec6:	464d      	mov	r5, r9
  350ec8:	4644      	mov	r4, r8
  350eca:	b4f0      	push	{r4, r5, r6, r7}
  350ecc:	4c4e      	ldr	r4, [pc, #312]	(351008 <_ZN13CameraManagerC2EfffP11LevelObject+0x148>)
  350ece:	b087      	sub	sp, #28
  350ed0:	4d4e      	ldr	r5, [pc, #312]	(35100c <_ZN13CameraManagerC2EfffP11LevelObject+0x14c>)
  350ed2:	4693      	mov	fp, r2
  350ed4:	46a0      	mov	r8, r4
  350ed6:	9a10      	ldr	r2, [sp, #64]
  350ed8:	44f8      	add	r8, pc
  350eda:	2700      	movs	r7, #0
  350edc:	4445      	add	r5, r8
  350ede:	1c04      	adds	r4, r0, #0
  350ee0:	4692      	mov	sl, r2
  350ee2:	4689      	mov	r9, r1
  350ee4:	9301      	str	r3, [sp, #4]
  350ee6:	1c29      	adds	r1, r5, #0
  350ee8:	6047      	str	r7, [r0, #4]
  350eea:	222f      	movs	r2, #47
  350eec:	2301      	movs	r3, #1
  350eee:	203c      	movs	r0, #60
  350ef0:	f730 fb16 	bl	281520 <_Z11CustomAllocjPKcii>
  350ef4:	4651      	mov	r1, sl
  350ef6:	1c06      	adds	r6, r0, #0
  350ef8:	f002 f862 	bl	352fc0 <_ZN12FollowCameraC1EP9Character>
  350efc:	1c29      	adds	r1, r5, #0
  350efe:	2230      	movs	r2, #48
  350f00:	2301      	movs	r3, #1
  350f02:	60e6      	str	r6, [r4, #12]
  350f04:	205c      	movs	r0, #92
  350f06:	f730 fb0b 	bl	281520 <_Z11CustomAllocjPKcii>
  350f0a:	4651      	mov	r1, sl
  350f0c:	1c06      	adds	r6, r0, #0
  350f0e:	f003 fc51 	bl	3547b4 <_ZN13VehicleCameraC1EP11LevelObject>
  350f12:	1c29      	adds	r1, r5, #0
  350f14:	2231      	movs	r2, #49
  350f16:	2301      	movs	r3, #1
  350f18:	6126      	str	r6, [r4, #16]
  350f1a:	2084      	movs	r0, #132
  350f1c:	f730 fb00 	bl	281520 <_Z11CustomAllocjPKcii>
  350f20:	4651      	mov	r1, sl
  350f22:	1c06      	adds	r6, r0, #0
  350f24:	f001 fac6 	bl	3524b4 <_ZN12FlyingCameraC1EP11LevelObject>
  350f28:	1c29      	adds	r1, r5, #0
  350f2a:	2232      	movs	r2, #50
  350f2c:	2301      	movs	r3, #1
  350f2e:	6166      	str	r6, [r4, #20]
  350f30:	2048      	movs	r0, #72
  350f32:	f730 faf5 	bl	281520 <_Z11CustomAllocjPKcii>
  350f36:	1c06      	adds	r6, r0, #0
  350f38:	f002 fac8 	bl	3534cc <_ZN9FPSCameraC1Ev>
  350f3c:	1c29      	adds	r1, r5, #0
  350f3e:	2233      	movs	r2, #51
  350f40:	2301      	movs	r3, #1
  350f42:	61a6      	str	r6, [r4, #24]
  350f44:	2048      	movs	r0, #72
  350f46:	f730 faeb 	bl	281520 <_Z11CustomAllocjPKcii>
  350f4a:	1c05      	adds	r5, r0, #0
  350f4c:	f000 fd1e 	bl	35198c <_ZN11DebugCameraC1Ev>
  350f50:	2324      	movs	r3, #36
  350f52:	54e7      	strb	r7, [r4, r3]
  350f54:	2325      	movs	r3, #37
  350f56:	54e7      	strb	r7, [r4, r3]
  350f58:	2326      	movs	r3, #38
  350f5a:	54e7      	strb	r7, [r4, r3]
  350f5c:	2254      	movs	r2, #84
  350f5e:	2301      	movs	r3, #1
  350f60:	54a3      	strb	r3, [r4, r2]
  350f62:	2284      	movs	r2, #132
  350f64:	50a7      	str	r7, [r4, r2]
  350f66:	61e5      	str	r5, [r4, #28]
  350f68:	2288      	movs	r2, #136
  350f6a:	2500      	movs	r5, #0
  350f6c:	6227      	str	r7, [r4, #32]
  350f6e:	62a5      	str	r5, [r4, #40]
  350f70:	62e5      	str	r5, [r4, #44]
  350f72:	6325      	str	r5, [r4, #48]
  350f74:	6365      	str	r5, [r4, #52]
  350f76:	63a5      	str	r5, [r4, #56]
  350f78:	63e5      	str	r5, [r4, #60]
  350f7a:	6425      	str	r5, [r4, #64]
  350f7c:	6465      	str	r5, [r4, #68]
  350f7e:	64a5      	str	r5, [r4, #72]
  350f80:	6527      	str	r7, [r4, #80]
  350f82:	65e5      	str	r5, [r4, #92]
  350f84:	6625      	str	r5, [r4, #96]
  350f86:	6665      	str	r5, [r4, #100]
  350f88:	66a5      	str	r5, [r4, #104]
  350f8a:	66e5      	str	r5, [r4, #108]
  350f8c:	6725      	str	r5, [r4, #112]
  350f8e:	6765      	str	r5, [r4, #116]
  350f90:	67a5      	str	r5, [r4, #120]
  350f92:	67e5      	str	r5, [r4, #124]
  350f94:	54a3      	strb	r3, [r4, r2]
  350f96:	f731 fa37 	bl	282408 <_ZN11Application11GetInstanceEv>
  350f9a:	4b1d      	ldr	r3, [pc, #116]	(351010 <_ZN13CameraManagerC2EfffP11LevelObject+0x150>)
  350f9c:	491d      	ldr	r1, [pc, #116]	(351014 <_ZN13CameraManagerC2EfffP11LevelObject+0x154>)
  350f9e:	58c3      	ldr	r3, [r0, r3]
  350fa0:	4441      	add	r1, r8
  350fa2:	69de      	ldr	r6, [r3, #28]
  350fa4:	6833      	ldr	r3, [r6, #0]
  350fa6:	6872      	ldr	r2, [r6, #4]
  350fa8:	1c30      	adds	r0, r6, #0
  350faa:	6edb      	ldr	r3, [r3, #108]
  350fac:	4798      	blx	r3
  350fae:	23e4      	movs	r3, #228
  350fb0:	58f0      	ldr	r0, [r6, r3]
  350fb2:	2398      	movs	r3, #152
  350fb4:	005b      	lsls	r3, r3, #1
  350fb6:	6020      	str	r0, [r4, #0]
  350fb8:	6802      	ldr	r2, [r0, #0]
  350fba:	4649      	mov	r1, r9
  350fbc:	58d3      	ldr	r3, [r2, r3]
  350fbe:	4798      	blx	r3
  350fc0:	6820      	ldr	r0, [r4, #0]
  350fc2:	239a      	movs	r3, #154
  350fc4:	005b      	lsls	r3, r3, #1
  350fc6:	6802      	ldr	r2, [r0, #0]
  350fc8:	4659      	mov	r1, fp
  350fca:	58d3      	ldr	r3, [r2, r3]
  350fcc:	4798      	blx	r3
  350fce:	6820      	ldr	r0, [r4, #0]
  350fd0:	239e      	movs	r3, #158
  350fd2:	005b      	lsls	r3, r3, #1
  350fd4:	6802      	ldr	r2, [r0, #0]
  350fd6:	9901      	ldr	r1, [sp, #4]
  350fd8:	58d3      	ldr	r3, [r2, r3]
  350fda:	4798      	blx	r3
  350fdc:	6820      	ldr	r0, [r4, #0]
  350fde:	238a      	movs	r3, #138
  350fe0:	005b      	lsls	r3, r3, #1
  350fe2:	6802      	ldr	r2, [r0, #0]
  350fe4:	a903      	add	r1, sp, #12
  350fe6:	58d3      	ldr	r3, [r2, r3]
  350fe8:	22fe      	movs	r2, #254
  350fea:	0592      	lsls	r2, r2, #22
  350fec:	9503      	str	r5, [sp, #12]
  350fee:	604d      	str	r5, [r1, #4]
  350ff0:	608a      	str	r2, [r1, #8]
  350ff2:	4798      	blx	r3
  350ff4:	b007      	add	sp, #28
  350ff6:	60a7      	str	r7, [r4, #8]
  350ff8:	1c20      	adds	r0, r4, #0
  350ffa:	bc3c      	pop	{r2, r3, r4, r5}
  350ffc:	4690      	mov	r8, r2
  350ffe:	4699      	mov	r9, r3
  351000:	46a2      	mov	sl, r4
  351002:	46ab      	mov	fp, r5
  351004:	bdf0      	pop	{r4, r5, r6, r7, pc}
  351006:	46c0      	nop			(mov r8, r8)
  351008:	00322cac 	.word	0x00322cac
  35100c:	fff4efd8 	.word	0xfff4efd8
  351010:	000179bc 	.word	0x000179bc
  351014:	fff4f01c 	.word	0xfff4f01c
