/* _ZN7Mission4drawEv
 * Mission::draw()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60096
 * Address: 0x002e4db1  Size: 0xf0
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60096
 * Status: analysis listing
 */

002e4db0 <_ZN7Mission4drawEv>:
  2e4db0:	b570      	push	{r4, r5, r6, lr}
  2e4db2:	b08c      	sub	sp, #48
  2e4db4:	1c04      	adds	r4, r0, #0
  2e4db6:	f79d fb27 	bl	282408 <_ZN11Application11GetInstanceEv>
  2e4dba:	a90b      	add	r1, sp, #44
  2e4dbc:	aa0a      	add	r2, sp, #40
  2e4dbe:	1c05      	adds	r5, r0, #0
  2e4dc0:	f79e fc84 	bl	2836cc <_ZNK11Application19GetScreenDimensionsERiS0_>
  2e4dc4:	4b34      	ldr	r3, [pc, #208]	(2e4e98 <_ZN7Mission4drawEv+0xe8>)
  2e4dc6:	58eb      	ldr	r3, [r5, r3]
  2e4dc8:	695d      	ldr	r5, [r3, #20]
  2e4dca:	69e3      	ldr	r3, [r4, #28]
  2e4dcc:	2b02      	cmp	r3, #2
  2e4dce:	d00c      	beq.n	2e4dea <_ZN7Mission4drawEv+0x3a>
  2e4dd0:	2b02      	cmp	r3, #2
  2e4dd2:	dd0c      	ble.n	2e4dee <_ZN7Mission4drawEv+0x3e>
  2e4dd4:	2b03      	cmp	r3, #3
  2e4dd6:	d01b      	beq.n	2e4e10 <_ZN7Mission4drawEv+0x60>
  2e4dd8:	2b05      	cmp	r3, #5
  2e4dda:	d10a      	bne.n	2e4df2 <_ZN7Mission4drawEv+0x42>
  2e4ddc:	f071 f87e 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e4de0:	210b      	movs	r1, #11
  2e4de2:	4a2e      	ldr	r2, [pc, #184]	(2e4e9c <_ZN7Mission4drawEv+0xec>)
  2e4de4:	2300      	movs	r3, #0
  2e4de6:	f070 fa45 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2e4dea:	b00c      	add	sp, #48
  2e4dec:	bd70      	pop	{r4, r5, r6, pc}
  2e4dee:	2b01      	cmp	r3, #1
  2e4df0:	d02d      	beq.n	2e4e4e <_ZN7Mission4drawEv+0x9e>
  2e4df2:	6fa3      	ldr	r3, [r4, #120]
  2e4df4:	2b00      	cmp	r3, #0
  2e4df6:	ddf8      	ble.n	2e4dea <_ZN7Mission4drawEv+0x3a>
  2e4df8:	1c26      	adds	r6, r4, #0
  2e4dfa:	3658      	adds	r6, #88
  2e4dfc:	2500      	movs	r5, #0
  2e4dfe:	ce01      	ldmia	r6!, {r0}
  2e4e00:	3501      	adds	r5, #1
  2e4e02:	6803      	ldr	r3, [r0, #0]
  2e4e04:	68db      	ldr	r3, [r3, #12]
  2e4e06:	4798      	blx	r3
  2e4e08:	6fa3      	ldr	r3, [r4, #120]
  2e4e0a:	42ab      	cmp	r3, r5
  2e4e0c:	dcf7      	bgt.n	2e4dfe <_ZN7Mission4drawEv+0x4e>
  2e4e0e:	e7ec      	b.n	2e4dea <_ZN7Mission4drawEv+0x3a>
  2e4e10:	68e1      	ldr	r1, [r4, #12]
  2e4e12:	2000      	movs	r0, #0
  2e4e14:	2900      	cmp	r1, #0
  2e4e16:	dd04      	ble.n	2e4e22 <_ZN7Mission4drawEv+0x72>
  2e4e18:	68a3      	ldr	r3, [r4, #8]
  2e4e1a:	0218      	lsls	r0, r3, #8
  2e4e1c:	1ac0      	subs	r0, r0, r3
  2e4e1e:	f799 ecee 	blx	27e7fc <_stack+0x1fe7fc>
  2e4e22:	6923      	ldr	r3, [r4, #16]
  2e4e24:	2b01      	cmp	r3, #1
  2e4e26:	d034      	beq.n	2e4e92 <_ZN7Mission4drawEv+0xe2>
  2e4e28:	aa08      	add	r2, sp, #32
  2e4e2a:	2300      	movs	r3, #0
  2e4e2c:	70d0      	strb	r0, [r2, #3]
  2e4e2e:	7013      	strb	r3, [r2, #0]
  2e4e30:	7053      	strb	r3, [r2, #1]
  2e4e32:	7093      	strb	r3, [r2, #2]
  2e4e34:	9300      	str	r3, [sp, #0]
  2e4e36:	9301      	str	r3, [sp, #4]
  2e4e38:	9b0b      	ldr	r3, [sp, #44]
  2e4e3a:	466a      	mov	r2, sp
  2e4e3c:	1c28      	adds	r0, r5, #0
  2e4e3e:	9302      	str	r3, [sp, #8]
  2e4e40:	9b0a      	ldr	r3, [sp, #40]
  2e4e42:	9908      	ldr	r1, [sp, #32]
  2e4e44:	9303      	str	r3, [sp, #12]
  2e4e46:	2300      	movs	r3, #0
  2e4e48:	f183 fa3e 	bl	4682c8 <_ZN6glitch5video9C2DDriver15draw2DRectangleENS0_6SColorERKNS_4core4rectIiEEPS6_>
  2e4e4c:	e7cd      	b.n	2e4dea <_ZN7Mission4drawEv+0x3a>
  2e4e4e:	68e1      	ldr	r1, [r4, #12]
  2e4e50:	20ff      	movs	r0, #255
  2e4e52:	2900      	cmp	r1, #0
  2e4e54:	dd04      	ble.n	2e4e60 <_ZN7Mission4drawEv+0xb0>
  2e4e56:	68a3      	ldr	r3, [r4, #8]
  2e4e58:	0218      	lsls	r0, r3, #8
  2e4e5a:	1ac0      	subs	r0, r0, r3
  2e4e5c:	f799 ecce 	blx	27e7fc <_stack+0x1fe7fc>
  2e4e60:	6923      	ldr	r3, [r4, #16]
  2e4e62:	2b01      	cmp	r3, #1
  2e4e64:	d012      	beq.n	2e4e8c <_ZN7Mission4drawEv+0xdc>
  2e4e66:	aa09      	add	r2, sp, #36
  2e4e68:	2300      	movs	r3, #0
  2e4e6a:	70d0      	strb	r0, [r2, #3]
  2e4e6c:	7013      	strb	r3, [r2, #0]
  2e4e6e:	7053      	strb	r3, [r2, #1]
  2e4e70:	7093      	strb	r3, [r2, #2]
  2e4e72:	aa04      	add	r2, sp, #16
  2e4e74:	6053      	str	r3, [r2, #4]
  2e4e76:	9304      	str	r3, [sp, #16]
  2e4e78:	9b0b      	ldr	r3, [sp, #44]
  2e4e7a:	1c28      	adds	r0, r5, #0
  2e4e7c:	9909      	ldr	r1, [sp, #36]
  2e4e7e:	6093      	str	r3, [r2, #8]
  2e4e80:	9b0a      	ldr	r3, [sp, #40]
  2e4e82:	60d3      	str	r3, [r2, #12]
  2e4e84:	2300      	movs	r3, #0
  2e4e86:	f183 fa1f 	bl	4682c8 <_ZN6glitch5video9C2DDriver15draw2DRectangleENS0_6SColorERKNS_4core4rectIiEEPS6_>
  2e4e8a:	e7ae      	b.n	2e4dea <_ZN7Mission4drawEv+0x3a>
  2e4e8c:	23ff      	movs	r3, #255
  2e4e8e:	1a18      	subs	r0, r3, r0
  2e4e90:	e7e9      	b.n	2e4e66 <_ZN7Mission4drawEv+0xb6>
  2e4e92:	23ff      	movs	r3, #255
  2e4e94:	1a18      	subs	r0, r3, r0
  2e4e96:	e7c7      	b.n	2e4e28 <_ZN7Mission4drawEv+0x78>
  2e4e98:	000179bc 	.word	0x000179bc
  2e4e9c:	00003053 	.word	0x00003053
