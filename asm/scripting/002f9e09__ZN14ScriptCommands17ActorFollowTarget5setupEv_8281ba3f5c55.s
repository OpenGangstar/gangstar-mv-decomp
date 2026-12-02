/* _ZN14ScriptCommands17ActorFollowTarget5setupEv
 * ScriptCommands::ActorFollowTarget::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48414
 * Address: 0x002f9e09  Size: 0x174
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48414
 * Status: analysis listing
 */

002f9e08 <_ZN14ScriptCommands17ActorFollowTarget5setupEv>:
  2f9e08:	b5f0      	push	{r4, r5, r6, r7, lr}
  2f9e0a:	4647      	mov	r7, r8
  2f9e0c:	b480      	push	{r7}
  2f9e0e:	1c03      	adds	r3, r0, #0
  2f9e10:	6959      	ldr	r1, [r3, #20]
  2f9e12:	b086      	sub	sp, #24
  2f9e14:	6840      	ldr	r0, [r0, #4]
  2f9e16:	f7ee f82f 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f9e1a:	239e      	movs	r3, #158
  2f9e1c:	00db      	lsls	r3, r3, #3
  2f9e1e:	58c6      	ldr	r6, [r0, r3]
  2f9e20:	6803      	ldr	r3, [r0, #0]
  2f9e22:	2586      	movs	r5, #134
  2f9e24:	006d      	lsls	r5, r5, #1
  2f9e26:	595b      	ldr	r3, [r3, r5]
  2f9e28:	1c04      	adds	r4, r0, #0
  2f9e2a:	4798      	blx	r3
  2f9e2c:	2800      	cmp	r0, #0
  2f9e2e:	d100      	bne.n	2f9e32 <_ZN14ScriptCommands17ActorFollowTarget5setupEv+0x2a>
  2f9e30:	e07c      	b.n	2f9f2c <_ZN14ScriptCommands17ActorFollowTarget5setupEv+0x124>
  2f9e32:	4b4f      	ldr	r3, [pc, #316]	(2f9f70 <_ZN14ScriptCommands17ActorFollowTarget5setupEv+0x168>)
  2f9e34:	58e3      	ldr	r3, [r4, r3]
  2f9e36:	019a      	lsls	r2, r3, #6
  2f9e38:	d500      	bpl.n	2f9e3c <_ZN14ScriptCommands17ActorFollowTarget5setupEv+0x34>
  2f9e3a:	e07d      	b.n	2f9f38 <_ZN14ScriptCommands17ActorFollowTarget5setupEv+0x130>
  2f9e3c:	6822      	ldr	r2, [r4, #0]
  2f9e3e:	2386      	movs	r3, #134
  2f9e40:	005b      	lsls	r3, r3, #1
  2f9e42:	58d3      	ldr	r3, [r2, r3]
  2f9e44:	1c20      	adds	r0, r4, #0
  2f9e46:	4798      	blx	r3
  2f9e48:	6833      	ldr	r3, [r6, #0]
  2f9e4a:	af03      	add	r7, sp, #12
  2f9e4c:	1c05      	adds	r5, r0, #0
  2f9e4e:	6ddb      	ldr	r3, [r3, #92]
  2f9e50:	1c38      	adds	r0, r7, #0
  2f9e52:	1c31      	adds	r1, r6, #0
  2f9e54:	4798      	blx	r3
  2f9e56:	2264      	movs	r2, #100
  2f9e58:	1c20      	adds	r0, r4, #0
  2f9e5a:	1c39      	adds	r1, r7, #0
  2f9e5c:	f012 fc08 	bl	30c670 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEi>
  2f9e60:	6823      	ldr	r3, [r4, #0]
  2f9e62:	1c21      	adds	r1, r4, #0
  2f9e64:	4668      	mov	r0, sp
  2f9e66:	6ddb      	ldr	r3, [r3, #92]
  2f9e68:	4798      	blx	r3
  2f9e6a:	9900      	ldr	r1, [sp, #0]
  2f9e6c:	9803      	ldr	r0, [sp, #12]
  2f9e6e:	f784 ed1a 	blx	27e8a4 <_stack+0x1fe8a4>
  2f9e72:	466e      	mov	r6, sp
  2f9e74:	1c04      	adds	r4, r0, #0
  2f9e76:	6871      	ldr	r1, [r6, #4]
  2f9e78:	6878      	ldr	r0, [r7, #4]
  2f9e7a:	f784 ed14 	blx	27e8a4 <_stack+0x1fe8a4>
  2f9e7e:	68b1      	ldr	r1, [r6, #8]
  2f9e80:	4680      	mov	r8, r0
  2f9e82:	68b8      	ldr	r0, [r7, #8]
  2f9e84:	f784 ed0e 	blx	27e8a4 <_stack+0x1fe8a4>
  2f9e88:	682a      	ldr	r2, [r5, #0]
  2f9e8a:	23c8      	movs	r3, #200
  2f9e8c:	005b      	lsls	r3, r3, #1
  2f9e8e:	58d3      	ldr	r3, [r2, r3]
  2f9e90:	1c06      	adds	r6, r0, #0
  2f9e92:	1c28      	adds	r0, r5, #0
  2f9e94:	4798      	blx	r3
  2f9e96:	1c21      	adds	r1, r4, #0
  2f9e98:	1c07      	adds	r7, r0, #0
  2f9e9a:	1c20      	adds	r0, r4, #0
  2f9e9c:	f785 e976 	blx	27f18c <_stack+0x1ff18c>
  2f9ea0:	4641      	mov	r1, r8
  2f9ea2:	1c04      	adds	r4, r0, #0
  2f9ea4:	4640      	mov	r0, r8
  2f9ea6:	f785 e972 	blx	27f18c <_stack+0x1ff18c>
  2f9eaa:	1c01      	adds	r1, r0, #0
  2f9eac:	1c20      	adds	r0, r4, #0
  2f9eae:	f785 e896 	blx	27efdc <_stack+0x1fefdc>
  2f9eb2:	1c31      	adds	r1, r6, #0
  2f9eb4:	1c04      	adds	r4, r0, #0
  2f9eb6:	1c30      	adds	r0, r6, #0
  2f9eb8:	f785 e968 	blx	27f18c <_stack+0x1ff18c>
  2f9ebc:	1c01      	adds	r1, r0, #0
  2f9ebe:	1c20      	adds	r0, r4, #0
  2f9ec0:	f785 e88c 	blx	27efdc <_stack+0x1fefdc>
  2f9ec4:	492b      	ldr	r1, [pc, #172]	(2f9f74 <_ZN14ScriptCommands17ActorFollowTarget5setupEv+0x16c>)
  2f9ec6:	f784 ecee 	blx	27e8a4 <_stack+0x1fe8a4>
  2f9eca:	492b      	ldr	r1, [pc, #172]	(2f9f78 <_ZN14ScriptCommands17ActorFollowTarget5setupEv+0x170>)
  2f9ecc:	f785 e8f2 	blx	27f0b4 <_stack+0x1ff0b4>
  2f9ed0:	2100      	movs	r1, #0
  2f9ed2:	1c04      	adds	r4, r0, #0
  2f9ed4:	f784 ee84 	blx	27ebe0 <_stack+0x1febe0>
  2f9ed8:	2800      	cmp	r0, #0
  2f9eda:	d01d      	beq.n	2f9f18 <_ZN14ScriptCommands17ActorFollowTarget5setupEv+0x110>
  2f9edc:	2400      	movs	r4, #0
  2f9ede:	682a      	ldr	r2, [r5, #0]
  2f9ee0:	238c      	movs	r3, #140
  2f9ee2:	1c28      	adds	r0, r5, #0
  2f9ee4:	58d3      	ldr	r3, [r2, r3]
  2f9ee6:	4798      	blx	r3
  2f9ee8:	2180      	movs	r1, #128
  2f9eea:	05c9      	lsls	r1, r1, #23
  2f9eec:	f784 ee78 	blx	27ebe0 <_stack+0x1febe0>
  2f9ef0:	2800      	cmp	r0, #0
  2f9ef2:	d128      	bne.n	2f9f46 <_ZN14ScriptCommands17ActorFollowTarget5setupEv+0x13e>
  2f9ef4:	23c0      	movs	r3, #192
  2f9ef6:	005b      	lsls	r3, r3, #1
  2f9ef8:	58e9      	ldr	r1, [r5, r3]
  2f9efa:	2280      	movs	r2, #128
  2f9efc:	0592      	lsls	r2, r2, #22
  2f9efe:	430a      	orrs	r2, r1
  2f9f00:	50ea      	str	r2, [r5, r3]
  2f9f02:	1c20      	adds	r0, r4, #0
  2f9f04:	1c39      	adds	r1, r7, #0
  2f9f06:	f785 e942 	blx	27f18c <_stack+0x1ff18c>
  2f9f0a:	26a7      	movs	r6, #167
  2f9f0c:	00b6      	lsls	r6, r6, #2
  2f9f0e:	51a8      	str	r0, [r5, r6]
  2f9f10:	b006      	add	sp, #24
  2f9f12:	bc04      	pop	{r2}
  2f9f14:	4690      	mov	r8, r2
  2f9f16:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2f9f18:	21fe      	movs	r1, #254
  2f9f1a:	1c20      	adds	r0, r4, #0
  2f9f1c:	0589      	lsls	r1, r1, #22
  2f9f1e:	f784 ee60 	blx	27ebe0 <_stack+0x1febe0>
  2f9f22:	2800      	cmp	r0, #0
  2f9f24:	d11b      	bne.n	2f9f5e <_ZN14ScriptCommands17ActorFollowTarget5setupEv+0x156>
  2f9f26:	24fe      	movs	r4, #254
  2f9f28:	05a4      	lsls	r4, r4, #22
  2f9f2a:	e7e3      	b.n	2f9ef4 <_ZN14ScriptCommands17ActorFollowTarget5setupEv+0xec>
  2f9f2c:	6823      	ldr	r3, [r4, #0]
  2f9f2e:	1c20      	adds	r0, r4, #0
  2f9f30:	1c31      	adds	r1, r6, #0
  2f9f32:	69db      	ldr	r3, [r3, #28]
  2f9f34:	4798      	blx	r3
  2f9f36:	e7eb      	b.n	2f9f10 <_ZN14ScriptCommands17ActorFollowTarget5setupEv+0x108>
  2f9f38:	6823      	ldr	r3, [r4, #0]
  2f9f3a:	1c20      	adds	r0, r4, #0
  2f9f3c:	595b      	ldr	r3, [r3, r5]
  2f9f3e:	4798      	blx	r3
  2f9f40:	2800      	cmp	r0, #0
  2f9f42:	d1e5      	bne.n	2f9f10 <_ZN14ScriptCommands17ActorFollowTarget5setupEv+0x108>
  2f9f44:	e77a      	b.n	2f9e3c <_ZN14ScriptCommands17ActorFollowTarget5setupEv+0x34>
  2f9f46:	23c0      	movs	r3, #192
  2f9f48:	005b      	lsls	r3, r3, #1
  2f9f4a:	58e9      	ldr	r1, [r5, r3]
  2f9f4c:	2280      	movs	r2, #128
  2f9f4e:	0592      	lsls	r2, r2, #22
  2f9f50:	430a      	orrs	r2, r1
  2f9f52:	50ea      	str	r2, [r5, r3]
  2f9f54:	23a7      	movs	r3, #167
  2f9f56:	009b      	lsls	r3, r3, #2
  2f9f58:	2200      	movs	r2, #0
  2f9f5a:	50ea      	str	r2, [r5, r3]
  2f9f5c:	e7d8      	b.n	2f9f10 <_ZN14ScriptCommands17ActorFollowTarget5setupEv+0x108>
  2f9f5e:	21fa      	movs	r1, #250
  2f9f60:	1c20      	adds	r0, r4, #0
  2f9f62:	0589      	lsls	r1, r1, #22
  2f9f64:	f784 ee3c 	blx	27ebe0 <_stack+0x1febe0>
  2f9f68:	2800      	cmp	r0, #0
  2f9f6a:	d0c3      	beq.n	2f9ef4 <_ZN14ScriptCommands17ActorFollowTarget5setupEv+0xec>
  2f9f6c:	e7b7      	b.n	2f9ede <_ZN14ScriptCommands17ActorFollowTarget5setupEv+0xd6>
  2f9f6e:	46c0      	nop			(mov r8, r8)
  2f9f70:	00000584 	.word	0x00000584
  2f9f74:	48afc800 	.word	0x48afc800
  2f9f78:	4983d600 	.word	0x4983d600
