/* _ZN11MenuManagerC1Ev
 * MenuManager::MenuManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50810
 * Address: 0x00355dc5  Size: 0x118
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50810
 * Status: analysis listing
 */

00355dc4 <_ZN11MenuManagerC1Ev>:
  355dc4:	b570      	push	{r4, r5, r6, lr}
  355dc6:	4b41      	ldr	r3, [pc, #260]	(355ecc <_ZN11MenuManagerC1Ev+0x108>)
  355dc8:	4a41      	ldr	r2, [pc, #260]	(355ed0 <_ZN11MenuManagerC1Ev+0x10c>)
  355dca:	1c04      	adds	r4, r0, #0
  355dcc:	447b      	add	r3, pc
  355dce:	589a      	ldr	r2, [r3, r2]
  355dd0:	2300      	movs	r3, #0
  355dd2:	6043      	str	r3, [r0, #4]
  355dd4:	3208      	adds	r2, #8
  355dd6:	6002      	str	r2, [r0, #0]
  355dd8:	22fc      	movs	r2, #252
  355dda:	0592      	lsls	r2, r2, #22
  355ddc:	6282      	str	r2, [r0, #40]
  355dde:	4a3d      	ldr	r2, [pc, #244]	(355ed4 <_ZN11MenuManagerC1Ev+0x110>)
  355de0:	6083      	str	r3, [r0, #8]
  355de2:	60c3      	str	r3, [r0, #12]
  355de4:	6402      	str	r2, [r0, #64]
  355de6:	2201      	movs	r2, #1
  355de8:	4252      	negs	r2, r2
  355dea:	6103      	str	r3, [r0, #16]
  355dec:	6143      	str	r3, [r0, #20]
  355dee:	6183      	str	r3, [r0, #24]
  355df0:	62c3      	str	r3, [r0, #44]
  355df2:	6303      	str	r3, [r0, #48]
  355df4:	6343      	str	r3, [r0, #52]
  355df6:	6383      	str	r3, [r0, #56]
  355df8:	63c3      	str	r3, [r0, #60]
  355dfa:	6443      	str	r3, [r0, #68]
  355dfc:	6503      	str	r3, [r0, #80]
  355dfe:	6543      	str	r3, [r0, #84]
  355e00:	6583      	str	r3, [r0, #88]
  355e02:	65c3      	str	r3, [r0, #92]
  355e04:	1c03      	adds	r3, r0, #0
  355e06:	6482      	str	r2, [r0, #72]
  355e08:	64c2      	str	r2, [r0, #76]
  355e0a:	3360      	adds	r3, #96
  355e0c:	2000      	movs	r0, #0
  355e0e:	2100      	movs	r1, #0
  355e10:	2200      	movs	r2, #0
  355e12:	3010      	adds	r0, #16
  355e14:	6059      	str	r1, [r3, #4]
  355e16:	6019      	str	r1, [r3, #0]
  355e18:	6099      	str	r1, [r3, #8]
  355e1a:	60da      	str	r2, [r3, #12]
  355e1c:	3310      	adds	r3, #16
  355e1e:	2840      	cmp	r0, #64
  355e20:	d1f7      	bne.n	355e12 <_ZN11MenuManagerC1Ev+0x4e>
  355e22:	23b0      	movs	r3, #176
  355e24:	50e2      	str	r2, [r4, r3]
  355e26:	23b4      	movs	r3, #180
  355e28:	50e2      	str	r2, [r4, r3]
  355e2a:	23b8      	movs	r3, #184
  355e2c:	50e2      	str	r2, [r4, r3]
  355e2e:	23bc      	movs	r3, #188
  355e30:	54e2      	strb	r2, [r4, r3]
  355e32:	23bd      	movs	r3, #189
  355e34:	54e2      	strb	r2, [r4, r3]
  355e36:	23ea      	movs	r3, #234
  355e38:	005b      	lsls	r3, r3, #1
  355e3a:	2117      	movs	r1, #23
  355e3c:	50e1      	str	r1, [r4, r3]
  355e3e:	23ec      	movs	r3, #236
  355e40:	005b      	lsls	r3, r3, #1
  355e42:	31c3      	adds	r1, #195
  355e44:	54e2      	strb	r2, [r4, r3]
  355e46:	31ff      	adds	r1, #255
  355e48:	2301      	movs	r3, #1
  355e4a:	5463      	strb	r3, [r4, r1]
  355e4c:	21ed      	movs	r1, #237
  355e4e:	0049      	lsls	r1, r1, #1
  355e50:	5463      	strb	r3, [r4, r1]
  355e52:	4921      	ldr	r1, [pc, #132]	(355ed8 <_ZN11MenuManagerC1Ev+0x114>)
  355e54:	2501      	movs	r5, #1
  355e56:	426d      	negs	r5, r5
  355e58:	5463      	strb	r3, [r4, r1]
  355e5a:	23ee      	movs	r3, #238
  355e5c:	005b      	lsls	r3, r3, #1
  355e5e:	54e2      	strb	r2, [r4, r3]
  355e60:	23f0      	movs	r3, #240
  355e62:	005b      	lsls	r3, r3, #1
  355e64:	50e2      	str	r2, [r4, r3]
  355e66:	23f2      	movs	r3, #242
  355e68:	005b      	lsls	r3, r3, #1
  355e6a:	50e5      	str	r5, [r4, r3]
  355e6c:	23f4      	movs	r3, #244
  355e6e:	005b      	lsls	r3, r3, #1
  355e70:	50e2      	str	r2, [r4, r3]
  355e72:	23f6      	movs	r3, #246
  355e74:	005b      	lsls	r3, r3, #1
  355e76:	50e2      	str	r2, [r4, r3]
  355e78:	23f8      	movs	r3, #248
  355e7a:	005b      	lsls	r3, r3, #1
  355e7c:	50e2      	str	r2, [r4, r3]
  355e7e:	23fa      	movs	r3, #250
  355e80:	005b      	lsls	r3, r3, #1
  355e82:	54e2      	strb	r2, [r4, r3]
  355e84:	23fc      	movs	r3, #252
  355e86:	005b      	lsls	r3, r3, #1
  355e88:	54e2      	strb	r2, [r4, r3]
  355e8a:	23fe      	movs	r3, #254
  355e8c:	005b      	lsls	r3, r3, #1
  355e8e:	50e2      	str	r2, [r4, r3]
  355e90:	23bc      	movs	r3, #188
  355e92:	005b      	lsls	r3, r3, #1
  355e94:	18e0      	adds	r0, r4, r3
  355e96:	2100      	movs	r1, #0
  355e98:	225c      	movs	r2, #92
  355e9a:	f728 ed5e 	blx	27e958 <_stack+0x1fe958>
  355e9e:	1c20      	adds	r0, r4, #0
  355ea0:	2102      	movs	r1, #2
  355ea2:	4249      	negs	r1, r1
  355ea4:	225c      	movs	r2, #92
  355ea6:	30c0      	adds	r0, #192
  355ea8:	f728 ed56 	blx	27e958 <_stack+0x1fe958>
  355eac:	238e      	movs	r3, #142
  355eae:	005b      	lsls	r3, r3, #1
  355eb0:	18e0      	adds	r0, r4, r3
  355eb2:	2100      	movs	r1, #0
  355eb4:	225c      	movs	r2, #92
  355eb6:	f728 ed50 	blx	27e958 <_stack+0x1fe958>
  355eba:	1c20      	adds	r0, r4, #0
  355ebc:	1c29      	adds	r1, r5, #0
  355ebe:	2210      	movs	r2, #16
  355ec0:	30a0      	adds	r0, #160
  355ec2:	f728 ed4a 	blx	27e958 <_stack+0x1fe958>
  355ec6:	1c20      	adds	r0, r4, #0
  355ec8:	bd70      	pop	{r4, r5, r6, pc}
  355eca:	46c0      	nop			(mov r8, r8)
  355ecc:	0031ddb8 	.word	0x0031ddb8
  355ed0:	00002a20 	.word	0x00002a20
  355ed4:	3c23d70a 	.word	0x3c23d70a
  355ed8:	000001db 	.word	0x000001db
