/* _ZN13CameraManagerC1EfffP11LevelObject
 * CameraManager::CameraManager(float, float, float, LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62653
 * Address: 0x00350d15  Size: 0x158
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62653
 * Status: analysis listing
 */

00350d14 <_ZN13CameraManagerC1EfffP11LevelObject>:
  350d14:	b5f0      	push	{r4, r5, r6, r7, lr}
  350d16:	465f      	mov	r7, fp
  350d18:	4656      	mov	r6, sl
  350d1a:	464d      	mov	r5, r9
  350d1c:	4644      	mov	r4, r8
  350d1e:	b4f0      	push	{r4, r5, r6, r7}
  350d20:	4c4e      	ldr	r4, [pc, #312]	(350e5c <_ZN13CameraManagerC1EfffP11LevelObject+0x148>)
  350d22:	b087      	sub	sp, #28
  350d24:	4d4e      	ldr	r5, [pc, #312]	(350e60 <_ZN13CameraManagerC1EfffP11LevelObject+0x14c>)
  350d26:	4693      	mov	fp, r2
  350d28:	46a0      	mov	r8, r4
  350d2a:	9a10      	ldr	r2, [sp, #64]
  350d2c:	44f8      	add	r8, pc
  350d2e:	2700      	movs	r7, #0
  350d30:	4445      	add	r5, r8
  350d32:	1c04      	adds	r4, r0, #0
  350d34:	4692      	mov	sl, r2
  350d36:	4689      	mov	r9, r1
  350d38:	9301      	str	r3, [sp, #4]
  350d3a:	1c29      	adds	r1, r5, #0
  350d3c:	6047      	str	r7, [r0, #4]
  350d3e:	222f      	movs	r2, #47
  350d40:	2301      	movs	r3, #1
  350d42:	203c      	movs	r0, #60
  350d44:	f730 fbec 	bl	281520 <_Z11CustomAllocjPKcii>
  350d48:	4651      	mov	r1, sl
  350d4a:	1c06      	adds	r6, r0, #0
  350d4c:	f002 f938 	bl	352fc0 <_ZN12FollowCameraC1EP9Character>
  350d50:	1c29      	adds	r1, r5, #0
  350d52:	2230      	movs	r2, #48
  350d54:	2301      	movs	r3, #1
  350d56:	60e6      	str	r6, [r4, #12]
  350d58:	205c      	movs	r0, #92
  350d5a:	f730 fbe1 	bl	281520 <_Z11CustomAllocjPKcii>
  350d5e:	4651      	mov	r1, sl
  350d60:	1c06      	adds	r6, r0, #0
  350d62:	f003 fd27 	bl	3547b4 <_ZN13VehicleCameraC1EP11LevelObject>
  350d66:	1c29      	adds	r1, r5, #0
  350d68:	2231      	movs	r2, #49
  350d6a:	2301      	movs	r3, #1
  350d6c:	6126      	str	r6, [r4, #16]
  350d6e:	2084      	movs	r0, #132
  350d70:	f730 fbd6 	bl	281520 <_Z11CustomAllocjPKcii>
  350d74:	4651      	mov	r1, sl
  350d76:	1c06      	adds	r6, r0, #0
  350d78:	f001 fb9c 	bl	3524b4 <_ZN12FlyingCameraC1EP11LevelObject>
  350d7c:	1c29      	adds	r1, r5, #0
  350d7e:	2232      	movs	r2, #50
  350d80:	2301      	movs	r3, #1
  350d82:	6166      	str	r6, [r4, #20]
  350d84:	2048      	movs	r0, #72
  350d86:	f730 fbcb 	bl	281520 <_Z11CustomAllocjPKcii>
  350d8a:	1c06      	adds	r6, r0, #0
  350d8c:	f002 fb9e 	bl	3534cc <_ZN9FPSCameraC1Ev>
  350d90:	1c29      	adds	r1, r5, #0
  350d92:	2233      	movs	r2, #51
  350d94:	2301      	movs	r3, #1
  350d96:	61a6      	str	r6, [r4, #24]
  350d98:	2048      	movs	r0, #72
  350d9a:	f730 fbc1 	bl	281520 <_Z11CustomAllocjPKcii>
  350d9e:	1c05      	adds	r5, r0, #0
  350da0:	f000 fdf4 	bl	35198c <_ZN11DebugCameraC1Ev>
  350da4:	2324      	movs	r3, #36
  350da6:	54e7      	strb	r7, [r4, r3]
  350da8:	2325      	movs	r3, #37
  350daa:	54e7      	strb	r7, [r4, r3]
  350dac:	2326      	movs	r3, #38
  350dae:	54e7      	strb	r7, [r4, r3]
  350db0:	2254      	movs	r2, #84
  350db2:	2301      	movs	r3, #1
  350db4:	54a3      	strb	r3, [r4, r2]
  350db6:	2284      	movs	r2, #132
  350db8:	50a7      	str	r7, [r4, r2]
  350dba:	61e5      	str	r5, [r4, #28]
  350dbc:	2288      	movs	r2, #136
  350dbe:	2500      	movs	r5, #0
  350dc0:	6227      	str	r7, [r4, #32]
  350dc2:	62a5      	str	r5, [r4, #40]
  350dc4:	62e5      	str	r5, [r4, #44]
  350dc6:	6325      	str	r5, [r4, #48]
  350dc8:	6365      	str	r5, [r4, #52]
  350dca:	63a5      	str	r5, [r4, #56]
  350dcc:	63e5      	str	r5, [r4, #60]
  350dce:	6425      	str	r5, [r4, #64]
  350dd0:	6465      	str	r5, [r4, #68]
  350dd2:	64a5      	str	r5, [r4, #72]
  350dd4:	6527      	str	r7, [r4, #80]
  350dd6:	65e5      	str	r5, [r4, #92]
  350dd8:	6625      	str	r5, [r4, #96]
  350dda:	6665      	str	r5, [r4, #100]
  350ddc:	66a5      	str	r5, [r4, #104]
  350dde:	66e5      	str	r5, [r4, #108]
  350de0:	6725      	str	r5, [r4, #112]
  350de2:	6765      	str	r5, [r4, #116]
  350de4:	67a5      	str	r5, [r4, #120]
  350de6:	67e5      	str	r5, [r4, #124]
  350de8:	54a3      	strb	r3, [r4, r2]
  350dea:	f731 fb0d 	bl	282408 <_ZN11Application11GetInstanceEv>
  350dee:	4b1d      	ldr	r3, [pc, #116]	(350e64 <_ZN13CameraManagerC1EfffP11LevelObject+0x150>)
  350df0:	491d      	ldr	r1, [pc, #116]	(350e68 <_ZN13CameraManagerC1EfffP11LevelObject+0x154>)
  350df2:	58c3      	ldr	r3, [r0, r3]
  350df4:	4441      	add	r1, r8
  350df6:	69de      	ldr	r6, [r3, #28]
  350df8:	6833      	ldr	r3, [r6, #0]
  350dfa:	6872      	ldr	r2, [r6, #4]
  350dfc:	1c30      	adds	r0, r6, #0
  350dfe:	6edb      	ldr	r3, [r3, #108]
  350e00:	4798      	blx	r3
  350e02:	23e4      	movs	r3, #228
  350e04:	58f0      	ldr	r0, [r6, r3]
  350e06:	2398      	movs	r3, #152
  350e08:	005b      	lsls	r3, r3, #1
  350e0a:	6020      	str	r0, [r4, #0]
  350e0c:	6802      	ldr	r2, [r0, #0]
  350e0e:	4649      	mov	r1, r9
  350e10:	58d3      	ldr	r3, [r2, r3]
  350e12:	4798      	blx	r3
  350e14:	6820      	ldr	r0, [r4, #0]
  350e16:	239a      	movs	r3, #154
  350e18:	005b      	lsls	r3, r3, #1
  350e1a:	6802      	ldr	r2, [r0, #0]
  350e1c:	4659      	mov	r1, fp
  350e1e:	58d3      	ldr	r3, [r2, r3]
  350e20:	4798      	blx	r3
  350e22:	6820      	ldr	r0, [r4, #0]
  350e24:	239e      	movs	r3, #158
  350e26:	005b      	lsls	r3, r3, #1
  350e28:	6802      	ldr	r2, [r0, #0]
  350e2a:	9901      	ldr	r1, [sp, #4]
  350e2c:	58d3      	ldr	r3, [r2, r3]
  350e2e:	4798      	blx	r3
  350e30:	6820      	ldr	r0, [r4, #0]
  350e32:	238a      	movs	r3, #138
  350e34:	005b      	lsls	r3, r3, #1
  350e36:	6802      	ldr	r2, [r0, #0]
  350e38:	a903      	add	r1, sp, #12
  350e3a:	58d3      	ldr	r3, [r2, r3]
  350e3c:	22fe      	movs	r2, #254
  350e3e:	0592      	lsls	r2, r2, #22
  350e40:	9503      	str	r5, [sp, #12]
  350e42:	604d      	str	r5, [r1, #4]
  350e44:	608a      	str	r2, [r1, #8]
  350e46:	4798      	blx	r3
  350e48:	b007      	add	sp, #28
  350e4a:	60a7      	str	r7, [r4, #8]
  350e4c:	1c20      	adds	r0, r4, #0
  350e4e:	bc3c      	pop	{r2, r3, r4, r5}
  350e50:	4690      	mov	r8, r2
  350e52:	4699      	mov	r9, r3
  350e54:	46a2      	mov	sl, r4
  350e56:	46ab      	mov	fp, r5
  350e58:	bdf0      	pop	{r4, r5, r6, r7, pc}
  350e5a:	46c0      	nop			(mov r8, r8)
  350e5c:	00322e58 	.word	0x00322e58
  350e60:	fff4efd8 	.word	0xfff4efd8
  350e64:	000179bc 	.word	0x000179bc
  350e68:	fff4f01c 	.word	0xfff4f01c
