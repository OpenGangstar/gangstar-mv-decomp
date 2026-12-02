/* _ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE
 * ASprite::Renderer::Renderer(boost::intrusive_ptr<glitch::video::ITexture>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52142
 * Address: 0x00364f5d  Size: 0x244
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52142
 * Status: analysis listing
 */

00364f5c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE>:
  364f5c:	b5f0      	push	{r4, r5, r6, r7, lr}
  364f5e:	4e8b      	ldr	r6, [pc, #556]	(36518c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x230>)
  364f60:	4b8b      	ldr	r3, [pc, #556]	(365190 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x234>)
  364f62:	b097      	sub	sp, #92
  364f64:	447e      	add	r6, pc
  364f66:	58f3      	ldr	r3, [r6, r3]
  364f68:	1c04      	adds	r4, r0, #0
  364f6a:	3308      	adds	r3, #8
  364f6c:	6003      	str	r3, [r0, #0]
  364f6e:	680b      	ldr	r3, [r1, #0]
  364f70:	6043      	str	r3, [r0, #4]
  364f72:	2b00      	cmp	r3, #0
  364f74:	d002      	beq.n	364f7c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x20>
  364f76:	685a      	ldr	r2, [r3, #4]
  364f78:	3201      	adds	r2, #1
  364f7a:	605a      	str	r2, [r3, #4]
  364f7c:	2300      	movs	r3, #0
  364f7e:	60a3      	str	r3, [r4, #8]
  364f80:	6163      	str	r3, [r4, #20]
  364f82:	61a3      	str	r3, [r4, #24]
  364f84:	4b83      	ldr	r3, [pc, #524]	(365194 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x238>)
  364f86:	af15      	add	r7, sp, #84
  364f88:	58f3      	ldr	r3, [r6, r3]
  364f8a:	601c      	str	r4, [r3, #0]
  364f8c:	f71d fa3c 	bl	282408 <_ZN11Application11GetInstanceEv>
  364f90:	4b81      	ldr	r3, [pc, #516]	(365198 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x23c>)
  364f92:	2207      	movs	r2, #7
  364f94:	58c3      	ldr	r3, [r0, r3]
  364f96:	1c38      	adds	r0, r7, #0
  364f98:	691d      	ldr	r5, [r3, #16]
  364f9a:	23dc      	movs	r3, #220
  364f9c:	58e9      	ldr	r1, [r5, r3]
  364f9e:	f0db f913 	bl	4401c8 <_ZN6glitch5video24CMaterialRendererManager22createMaterialInstanceENS0_15E_MATERIAL_TYPEE>
  364fa2:	9b15      	ldr	r3, [sp, #84]
  364fa4:	2200      	movs	r2, #0
  364fa6:	9311      	str	r3, [sp, #68]
  364fa8:	2b00      	cmp	r3, #0
  364faa:	d003      	beq.n	364fb4 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x58>
  364fac:	681a      	ldr	r2, [r3, #0]
  364fae:	3201      	adds	r2, #1
  364fb0:	601a      	str	r2, [r3, #0]
  364fb2:	9a11      	ldr	r2, [sp, #68]
  364fb4:	68a3      	ldr	r3, [r4, #8]
  364fb6:	a811      	add	r0, sp, #68
  364fb8:	60a2      	str	r2, [r4, #8]
  364fba:	9311      	str	r3, [sp, #68]
  364fbc:	f71e fe02 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  364fc0:	1c38      	adds	r0, r7, #0
  364fc2:	f71e fdff 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  364fc6:	682a      	ldr	r2, [r5, #0]
  364fc8:	2388      	movs	r3, #136
  364fca:	58ef      	ldr	r7, [r5, r3]
  364fcc:	2380      	movs	r3, #128
  364fce:	58d3      	ldr	r3, [r2, r3]
  364fd0:	1c28      	adds	r0, r5, #0
  364fd2:	2110      	movs	r1, #16
  364fd4:	2200      	movs	r2, #0
  364fd6:	4798      	blx	r3
  364fd8:	6863      	ldr	r3, [r4, #4]
  364fda:	06ff      	lsls	r7, r7, #27
  364fdc:	0fff      	lsrs	r7, r7, #31
  364fde:	9314      	str	r3, [sp, #80]
  364fe0:	2b00      	cmp	r3, #0
  364fe2:	d002      	beq.n	364fea <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x8e>
  364fe4:	685a      	ldr	r2, [r3, #4]
  364fe6:	3201      	adds	r2, #1
  364fe8:	605a      	str	r2, [r3, #4]
  364fea:	682a      	ldr	r2, [r5, #0]
  364fec:	2380      	movs	r3, #128
  364fee:	1c28      	adds	r0, r5, #0
  364ff0:	58d3      	ldr	r3, [r2, r3]
  364ff2:	2110      	movs	r1, #16
  364ff4:	1c3a      	adds	r2, r7, #0
  364ff6:	4798      	blx	r3
  364ff8:	68a3      	ldr	r3, [r4, #8]
  364ffa:	2102      	movs	r1, #2
  364ffc:	2200      	movs	r2, #0
  364ffe:	6858      	ldr	r0, [r3, #4]
  365000:	f0d4 f98a 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  365004:	9b14      	ldr	r3, [sp, #80]
  365006:	1c01      	adds	r1, r0, #0
  365008:	2b00      	cmp	r3, #0
  36500a:	d017      	beq.n	36503c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0xe0>
  36500c:	2200      	movs	r2, #0
  36500e:	ab14      	add	r3, sp, #80
  365010:	68a0      	ldr	r0, [r4, #8]
  365012:	f0d2 ff23 	bl	437e5c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  365016:	9f14      	ldr	r7, [sp, #80]
  365018:	6a78      	ldr	r0, [r7, #36]
  36501a:	f719 eeba 	blx	27ed90 <_stack+0x1fed90>
  36501e:	1c01      	adds	r1, r0, #0
  365020:	20fe      	movs	r0, #254
  365022:	0580      	lsls	r0, r0, #22
  365024:	f71a e846 	blx	27f0b4 <_stack+0x1ff0b4>
  365028:	60e0      	str	r0, [r4, #12]
  36502a:	6ab8      	ldr	r0, [r7, #40]
  36502c:	f719 eeb0 	blx	27ed90 <_stack+0x1fed90>
  365030:	1c01      	adds	r1, r0, #0
  365032:	20fe      	movs	r0, #254
  365034:	0580      	lsls	r0, r0, #22
  365036:	f71a e83e 	blx	27f0b4 <_stack+0x1ff0b4>
  36503a:	6120      	str	r0, [r4, #16]
  36503c:	2280      	movs	r2, #128
  36503e:	a813      	add	r0, sp, #76
  365040:	2101      	movs	r1, #1
  365042:	02d2      	lsls	r2, r2, #11
  365044:	f0c6 f8aa 	bl	42b19c <_ZN6glitch5video14CVertexStreams8allocateEhj>
  365048:	9b13      	ldr	r3, [sp, #76]
  36504a:	2b00      	cmp	r3, #0
  36504c:	d002      	beq.n	365054 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0xf8>
  36504e:	681a      	ldr	r2, [r3, #0]
  365050:	3201      	adds	r2, #1
  365052:	601a      	str	r2, [r3, #0]
  365054:	6967      	ldr	r7, [r4, #20]
  365056:	6163      	str	r3, [r4, #20]
  365058:	2f00      	cmp	r7, #0
  36505a:	d005      	beq.n	365068 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x10c>
  36505c:	683b      	ldr	r3, [r7, #0]
  36505e:	3b01      	subs	r3, #1
  365060:	603b      	str	r3, [r7, #0]
  365062:	2b00      	cmp	r3, #0
  365064:	d100      	bne.n	365068 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x10c>
  365066:	e089      	b.n	36517c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x220>
  365068:	9f13      	ldr	r7, [sp, #76]
  36506a:	2f00      	cmp	r7, #0
  36506c:	d005      	beq.n	36507a <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x11e>
  36506e:	683b      	ldr	r3, [r7, #0]
  365070:	3b01      	subs	r3, #1
  365072:	603b      	str	r3, [r7, #0]
  365074:	2b00      	cmp	r3, #0
  365076:	d100      	bne.n	36507a <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x11e>
  365078:	e079      	b.n	36516e <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x212>
  36507a:	682a      	ldr	r2, [r5, #0]
  36507c:	2300      	movs	r3, #0
  36507e:	9300      	str	r3, [sp, #0]
  365080:	9301      	str	r3, [sp, #4]
  365082:	2301      	movs	r3, #1
  365084:	9302      	str	r3, [sp, #8]
  365086:	6d97      	ldr	r7, [r2, #88]
  365088:	a812      	add	r0, sp, #72
  36508a:	1c29      	adds	r1, r5, #0
  36508c:	2200      	movs	r2, #0
  36508e:	47b8      	blx	r7
  365090:	9b12      	ldr	r3, [sp, #72]
  365092:	6960      	ldr	r0, [r4, #20]
  365094:	930d      	str	r3, [sp, #52]
  365096:	2b00      	cmp	r3, #0
  365098:	d002      	beq.n	3650a0 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x144>
  36509a:	685a      	ldr	r2, [r3, #4]
  36509c:	3201      	adds	r2, #1
  36509e:	605a      	str	r2, [r3, #4]
  3650a0:	aa0d      	add	r2, sp, #52
  3650a2:	2300      	movs	r3, #0
  3650a4:	6053      	str	r3, [r2, #4]
  3650a6:	2306      	movs	r3, #6
  3650a8:	6093      	str	r3, [r2, #8]
  3650aa:	2303      	movs	r3, #3
  3650ac:	1c01      	adds	r1, r0, #0
  3650ae:	8193      	strh	r3, [r2, #12]
  3650b0:	2318      	movs	r3, #24
  3650b2:	81d3      	strh	r3, [r2, #14]
  3650b4:	3114      	adds	r1, #20
  3650b6:	f7fe fe97 	bl	363de8 <_ZN6glitch5video14CVertexStreams9setStreamEPNS0_13SVertexStreamERKNS0_17SVertexStreamDataEb.clone.5>
  3650ba:	980d      	ldr	r0, [sp, #52]
  3650bc:	2800      	cmp	r0, #0
  3650be:	d001      	beq.n	3650c4 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x168>
  3650c0:	f71d f814 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  3650c4:	9b12      	ldr	r3, [sp, #72]
  3650c6:	6960      	ldr	r0, [r4, #20]
  3650c8:	9309      	str	r3, [sp, #36]
  3650ca:	2b00      	cmp	r3, #0
  3650cc:	d002      	beq.n	3650d4 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x178>
  3650ce:	685a      	ldr	r2, [r3, #4]
  3650d0:	3201      	adds	r2, #1
  3650d2:	605a      	str	r2, [r3, #4]
  3650d4:	aa09      	add	r2, sp, #36
  3650d6:	230c      	movs	r3, #12
  3650d8:	6053      	str	r3, [r2, #4]
  3650da:	2306      	movs	r3, #6
  3650dc:	6093      	str	r3, [r2, #8]
  3650de:	2302      	movs	r3, #2
  3650e0:	1c01      	adds	r1, r0, #0
  3650e2:	8193      	strh	r3, [r2, #12]
  3650e4:	2318      	movs	r3, #24
  3650e6:	81d3      	strh	r3, [r2, #14]
  3650e8:	3124      	adds	r1, #36
  3650ea:	f7fe fe7d 	bl	363de8 <_ZN6glitch5video14CVertexStreams9setStreamEPNS0_13SVertexStreamERKNS0_17SVertexStreamDataEb.clone.5>
  3650ee:	9809      	ldr	r0, [sp, #36]
  3650f0:	2800      	cmp	r0, #0
  3650f2:	d001      	beq.n	3650f8 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x19c>
  3650f4:	f71c fffa 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  3650f8:	9b12      	ldr	r3, [sp, #72]
  3650fa:	6960      	ldr	r0, [r4, #20]
  3650fc:	9305      	str	r3, [sp, #20]
  3650fe:	2b00      	cmp	r3, #0
  365100:	d002      	beq.n	365108 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x1ac>
  365102:	685a      	ldr	r2, [r3, #4]
  365104:	3201      	adds	r2, #1
  365106:	605a      	str	r2, [r3, #4]
  365108:	aa05      	add	r2, sp, #20
  36510a:	2314      	movs	r3, #20
  36510c:	6053      	str	r3, [r2, #4]
  36510e:	2301      	movs	r3, #1
  365110:	6093      	str	r3, [r2, #8]
  365112:	2304      	movs	r3, #4
  365114:	1c01      	adds	r1, r0, #0
  365116:	8193      	strh	r3, [r2, #12]
  365118:	2318      	movs	r3, #24
  36511a:	81d3      	strh	r3, [r2, #14]
  36511c:	3134      	adds	r1, #52
  36511e:	f7fe fe63 	bl	363de8 <_ZN6glitch5video14CVertexStreams9setStreamEPNS0_13SVertexStreamERKNS0_17SVertexStreamDataEb.clone.5>
  365122:	9805      	ldr	r0, [sp, #20]
  365124:	2800      	cmp	r0, #0
  365126:	d001      	beq.n	36512c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x1d0>
  365128:	f71c ffe0 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  36512c:	6962      	ldr	r2, [r4, #20]
  36512e:	491b      	ldr	r1, [pc, #108]	(36519c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x240>)
  365130:	2380      	movs	r3, #128
  365132:	00db      	lsls	r3, r3, #3
  365134:	20c0      	movs	r0, #192
  365136:	6093      	str	r3, [r2, #8]
  365138:	1871      	adds	r1, r6, r1
  36513a:	2265      	movs	r2, #101
  36513c:	2302      	movs	r3, #2
  36513e:	01c0      	lsls	r0, r0, #7
  365140:	9d12      	ldr	r5, [sp, #72]
  365142:	f71c f9ed 	bl	281520 <_Z11CustomAllocjPKcii>
  365146:	21c0      	movs	r1, #192
  365148:	1c02      	adds	r2, r0, #0
  36514a:	01c9      	lsls	r1, r1, #7
  36514c:	1c28      	adds	r0, r5, #0
  36514e:	2301      	movs	r3, #1
  365150:	f0c6 faca 	bl	42b6e8 <_ZN6glitch5video7IBuffer5resetEjPvb>
  365154:	9812      	ldr	r0, [sp, #72]
  365156:	2800      	cmp	r0, #0
  365158:	d001      	beq.n	36515e <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x202>
  36515a:	f71c ffc7 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  36515e:	9814      	ldr	r0, [sp, #80]
  365160:	2800      	cmp	r0, #0
  365162:	d001      	beq.n	365168 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x20c>
  365164:	f71c ffc2 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  365168:	b017      	add	sp, #92
  36516a:	1c20      	adds	r0, r4, #0
  36516c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36516e:	1c38      	adds	r0, r7, #0
  365170:	f0c5 fcbc 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  365174:	1c38      	adds	r0, r7, #0
  365176:	f71c f955 	bl	281424 <_ZdlPv>
  36517a:	e77e      	b.n	36507a <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x11e>
  36517c:	1c38      	adds	r0, r7, #0
  36517e:	f0c5 fcb5 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  365182:	1c38      	adds	r0, r7, #0
  365184:	f71c f94e 	bl	281424 <_ZdlPv>
  365188:	e76e      	b.n	365068 <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x10c>
  36518a:	46c0      	nop			(mov r8, r8)
  36518c:	0030ec20 	.word	0x0030ec20
  365190:	0000195c 	.word	0x0000195c
  365194:	0000267c 	.word	0x0000267c
  365198:	000179bc 	.word	0x000179bc
  36519c:	fff510c8 	.word	0xfff510c8
