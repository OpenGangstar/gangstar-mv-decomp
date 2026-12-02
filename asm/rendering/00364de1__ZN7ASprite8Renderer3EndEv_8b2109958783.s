/* _ZN7ASprite8Renderer3EndEv
 * ASprite::Renderer::End()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67151
 * Address: 0x00364de1  Size: 0xb8
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67151
 * Status: analysis listing
 */

00364de0 <_ZN7ASprite8Renderer3EndEv>:
  364de0:	b570      	push	{r4, r5, r6, lr}
  364de2:	b08a      	sub	sp, #40
  364de4:	1c05      	adds	r5, r0, #0
  364de6:	f71d fb0f 	bl	282408 <_ZN11Application11GetInstanceEv>
  364dea:	4b2a      	ldr	r3, [pc, #168]	(364e94 <_ZN7ASprite8Renderer3EndEv+0xb4>)
  364dec:	1c2e      	adds	r6, r5, #0
  364dee:	3608      	adds	r6, #8
  364df0:	58c3      	ldr	r3, [r0, r3]
  364df2:	68a8      	ldr	r0, [r5, #8]
  364df4:	22ff      	movs	r2, #255
  364df6:	691c      	ldr	r4, [r3, #16]
  364df8:	2800      	cmp	r0, #0
  364dfa:	d002      	beq.n	364e02 <_ZN7ASprite8Renderer3EndEv+0x22>
  364dfc:	f0ce fc50 	bl	4336a0 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  364e00:	1c02      	adds	r2, r0, #0
  364e02:	1c20      	adds	r0, r4, #0
  364e04:	1c31      	adds	r1, r6, #0
  364e06:	2300      	movs	r3, #0
  364e08:	f100 ffd4 	bl	465db4 <_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEhPKNS3_INS0_19CVertexAttributeMapEEE>
  364e0c:	6822      	ldr	r2, [r4, #0]
  364e0e:	23dc      	movs	r3, #220
  364e10:	1c20      	adds	r0, r4, #0
  364e12:	58d3      	ldr	r3, [r2, r3]
  364e14:	2100      	movs	r1, #0
  364e16:	4798      	blx	r3
  364e18:	6822      	ldr	r2, [r4, #0]
  364e1a:	23ec      	movs	r3, #236
  364e1c:	1c20      	adds	r0, r4, #0
  364e1e:	58d3      	ldr	r3, [r2, r3]
  364e20:	2100      	movs	r1, #0
  364e22:	4798      	blx	r3
  364e24:	696b      	ldr	r3, [r5, #20]
  364e26:	9309      	str	r3, [sp, #36]
  364e28:	2b00      	cmp	r3, #0
  364e2a:	d002      	beq.n	364e32 <_ZN7ASprite8Renderer3EndEv+0x52>
  364e2c:	681a      	ldr	r2, [r3, #0]
  364e2e:	3201      	adds	r2, #1
  364e30:	601a      	str	r2, [r3, #0]
  364e32:	69a9      	ldr	r1, [r5, #24]
  364e34:	aa02      	add	r2, sp, #8
  364e36:	2300      	movs	r3, #0
  364e38:	6091      	str	r1, [r2, #8]
  364e3a:	6111      	str	r1, [r2, #16]
  364e3c:	21ff      	movs	r1, #255
  364e3e:	8291      	strh	r1, [r2, #20]
  364e40:	2106      	movs	r1, #6
  364e42:	6053      	str	r3, [r2, #4]
  364e44:	60d3      	str	r3, [r2, #12]
  364e46:	9302      	str	r3, [sp, #8]
  364e48:	82d1      	strh	r1, [r2, #22]
  364e4a:	6821      	ldr	r1, [r4, #0]
  364e4c:	1c20      	adds	r0, r4, #0
  364e4e:	6b8d      	ldr	r5, [r1, #56]
  364e50:	9308      	str	r3, [sp, #32]
  364e52:	ab08      	add	r3, sp, #32
  364e54:	9300      	str	r3, [sp, #0]
  364e56:	a909      	add	r1, sp, #36
  364e58:	2300      	movs	r3, #0
  364e5a:	47a8      	blx	r5
  364e5c:	9808      	ldr	r0, [sp, #32]
  364e5e:	2800      	cmp	r0, #0
  364e60:	d001      	beq.n	364e66 <_ZN7ASprite8Renderer3EndEv+0x86>
  364e62:	f71d f943 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  364e66:	9802      	ldr	r0, [sp, #8]
  364e68:	2800      	cmp	r0, #0
  364e6a:	d001      	beq.n	364e70 <_ZN7ASprite8Renderer3EndEv+0x90>
  364e6c:	f71d f93e 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  364e70:	9c09      	ldr	r4, [sp, #36]
  364e72:	2c00      	cmp	r4, #0
  364e74:	d004      	beq.n	364e80 <_ZN7ASprite8Renderer3EndEv+0xa0>
  364e76:	6823      	ldr	r3, [r4, #0]
  364e78:	3b01      	subs	r3, #1
  364e7a:	6023      	str	r3, [r4, #0]
  364e7c:	2b00      	cmp	r3, #0
  364e7e:	d001      	beq.n	364e84 <_ZN7ASprite8Renderer3EndEv+0xa4>
  364e80:	b00a      	add	sp, #40
  364e82:	bd70      	pop	{r4, r5, r6, pc}
  364e84:	1c20      	adds	r0, r4, #0
  364e86:	f0c5 fe31 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  364e8a:	1c20      	adds	r0, r4, #0
  364e8c:	f71c faca 	bl	281424 <_ZdlPv>
  364e90:	e7f6      	b.n	364e80 <_ZN7ASprite8Renderer3EndEv+0xa0>
  364e92:	46c0      	nop			(mov r8, r8)
  364e94:	000179bc 	.word	0x000179bc
