/* _ZN11MenuManagerC2Ev
 * MenuManager::MenuManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55418
 * Address: 0x00355fc1  Size: 0x118
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55418
 * Status: analysis listing
 */

00355fc0 <_ZN11MenuManagerC2Ev>:
  355fc0:	b570      	push	{r4, r5, r6, lr}
  355fc2:	4b41      	ldr	r3, [pc, #260]	(3560c8 <_ZN11MenuManagerC2Ev+0x108>)
  355fc4:	4a41      	ldr	r2, [pc, #260]	(3560cc <_ZN11MenuManagerC2Ev+0x10c>)
  355fc6:	1c04      	adds	r4, r0, #0
  355fc8:	447b      	add	r3, pc
  355fca:	589a      	ldr	r2, [r3, r2]
  355fcc:	2300      	movs	r3, #0
  355fce:	6043      	str	r3, [r0, #4]
  355fd0:	3208      	adds	r2, #8
  355fd2:	6002      	str	r2, [r0, #0]
  355fd4:	22fc      	movs	r2, #252
  355fd6:	0592      	lsls	r2, r2, #22
  355fd8:	6282      	str	r2, [r0, #40]
  355fda:	4a3d      	ldr	r2, [pc, #244]	(3560d0 <_ZN11MenuManagerC2Ev+0x110>)
  355fdc:	6083      	str	r3, [r0, #8]
  355fde:	60c3      	str	r3, [r0, #12]
  355fe0:	6402      	str	r2, [r0, #64]
  355fe2:	2201      	movs	r2, #1
  355fe4:	4252      	negs	r2, r2
  355fe6:	6103      	str	r3, [r0, #16]
  355fe8:	6143      	str	r3, [r0, #20]
  355fea:	6183      	str	r3, [r0, #24]
  355fec:	62c3      	str	r3, [r0, #44]
  355fee:	6303      	str	r3, [r0, #48]
  355ff0:	6343      	str	r3, [r0, #52]
  355ff2:	6383      	str	r3, [r0, #56]
  355ff4:	63c3      	str	r3, [r0, #60]
  355ff6:	6443      	str	r3, [r0, #68]
  355ff8:	6503      	str	r3, [r0, #80]
  355ffa:	6543      	str	r3, [r0, #84]
  355ffc:	6583      	str	r3, [r0, #88]
  355ffe:	65c3      	str	r3, [r0, #92]
  356000:	1c03      	adds	r3, r0, #0
  356002:	6482      	str	r2, [r0, #72]
  356004:	64c2      	str	r2, [r0, #76]
  356006:	3360      	adds	r3, #96
  356008:	2000      	movs	r0, #0
  35600a:	2100      	movs	r1, #0
  35600c:	2200      	movs	r2, #0
  35600e:	3010      	adds	r0, #16
  356010:	6059      	str	r1, [r3, #4]
  356012:	6019      	str	r1, [r3, #0]
  356014:	6099      	str	r1, [r3, #8]
  356016:	60da      	str	r2, [r3, #12]
  356018:	3310      	adds	r3, #16
  35601a:	2840      	cmp	r0, #64
  35601c:	d1f7      	bne.n	35600e <_ZN11MenuManagerC2Ev+0x4e>
  35601e:	23b0      	movs	r3, #176
  356020:	50e2      	str	r2, [r4, r3]
  356022:	23b4      	movs	r3, #180
  356024:	50e2      	str	r2, [r4, r3]
  356026:	23b8      	movs	r3, #184
  356028:	50e2      	str	r2, [r4, r3]
  35602a:	23bc      	movs	r3, #188
  35602c:	54e2      	strb	r2, [r4, r3]
  35602e:	23bd      	movs	r3, #189
  356030:	54e2      	strb	r2, [r4, r3]
  356032:	23ea      	movs	r3, #234
  356034:	005b      	lsls	r3, r3, #1
  356036:	2117      	movs	r1, #23
  356038:	50e1      	str	r1, [r4, r3]
  35603a:	23ec      	movs	r3, #236
  35603c:	005b      	lsls	r3, r3, #1
  35603e:	31c3      	adds	r1, #195
  356040:	54e2      	strb	r2, [r4, r3]
  356042:	31ff      	adds	r1, #255
  356044:	2301      	movs	r3, #1
  356046:	5463      	strb	r3, [r4, r1]
  356048:	21ed      	movs	r1, #237
  35604a:	0049      	lsls	r1, r1, #1
  35604c:	5463      	strb	r3, [r4, r1]
  35604e:	4921      	ldr	r1, [pc, #132]	(3560d4 <_ZN11MenuManagerC2Ev+0x114>)
  356050:	2501      	movs	r5, #1
  356052:	426d      	negs	r5, r5
  356054:	5463      	strb	r3, [r4, r1]
  356056:	23ee      	movs	r3, #238
  356058:	005b      	lsls	r3, r3, #1
  35605a:	54e2      	strb	r2, [r4, r3]
  35605c:	23f0      	movs	r3, #240
  35605e:	005b      	lsls	r3, r3, #1
  356060:	50e2      	str	r2, [r4, r3]
  356062:	23f2      	movs	r3, #242
  356064:	005b      	lsls	r3, r3, #1
  356066:	50e5      	str	r5, [r4, r3]
  356068:	23f4      	movs	r3, #244
  35606a:	005b      	lsls	r3, r3, #1
  35606c:	50e2      	str	r2, [r4, r3]
  35606e:	23f6      	movs	r3, #246
  356070:	005b      	lsls	r3, r3, #1
  356072:	50e2      	str	r2, [r4, r3]
  356074:	23f8      	movs	r3, #248
  356076:	005b      	lsls	r3, r3, #1
  356078:	50e2      	str	r2, [r4, r3]
  35607a:	23fa      	movs	r3, #250
  35607c:	005b      	lsls	r3, r3, #1
  35607e:	54e2      	strb	r2, [r4, r3]
  356080:	23fc      	movs	r3, #252
  356082:	005b      	lsls	r3, r3, #1
  356084:	54e2      	strb	r2, [r4, r3]
  356086:	23fe      	movs	r3, #254
  356088:	005b      	lsls	r3, r3, #1
  35608a:	50e2      	str	r2, [r4, r3]
  35608c:	23bc      	movs	r3, #188
  35608e:	005b      	lsls	r3, r3, #1
  356090:	18e0      	adds	r0, r4, r3
  356092:	2100      	movs	r1, #0
  356094:	225c      	movs	r2, #92
  356096:	f728 ec60 	blx	27e958 <_stack+0x1fe958>
  35609a:	1c20      	adds	r0, r4, #0
  35609c:	2102      	movs	r1, #2
  35609e:	4249      	negs	r1, r1
  3560a0:	225c      	movs	r2, #92
  3560a2:	30c0      	adds	r0, #192
  3560a4:	f728 ec58 	blx	27e958 <_stack+0x1fe958>
  3560a8:	238e      	movs	r3, #142
  3560aa:	005b      	lsls	r3, r3, #1
  3560ac:	18e0      	adds	r0, r4, r3
  3560ae:	2100      	movs	r1, #0
  3560b0:	225c      	movs	r2, #92
  3560b2:	f728 ec52 	blx	27e958 <_stack+0x1fe958>
  3560b6:	1c20      	adds	r0, r4, #0
  3560b8:	1c29      	adds	r1, r5, #0
  3560ba:	2210      	movs	r2, #16
  3560bc:	30a0      	adds	r0, #160
  3560be:	f728 ec4c 	blx	27e958 <_stack+0x1fe958>
  3560c2:	1c20      	adds	r0, r4, #0
  3560c4:	bd70      	pop	{r4, r5, r6, pc}
  3560c6:	46c0      	nop			(mov r8, r8)
  3560c8:	0031dbbc 	.word	0x0031dbbc
  3560cc:	00002a20 	.word	0x00002a20
  3560d0:	3c23d70a 	.word	0x3c23d70a
  3560d4:	000001db 	.word	0x000001db
