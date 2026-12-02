/* _ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE
 * ASprite::Renderer::AppendQuad(glitch::core::rect<int> const&, glitch::core::rect<int> const&, glitch::video::SColor const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68381
 * Address: 0x00363c49  Size: 0x19e
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68381
 * Status: analysis listing
 */

00363c48 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE>:
  363c48:	b5f0      	push	{r4, r5, r6, r7, lr}
  363c4a:	465f      	mov	r7, fp
  363c4c:	4656      	mov	r6, sl
  363c4e:	464d      	mov	r5, r9
  363c50:	4644      	mov	r4, r8
  363c52:	b4f0      	push	{r4, r5, r6, r7}
  363c54:	68c6      	ldr	r6, [r0, #12]
  363c56:	b087      	sub	sp, #28
  363c58:	1c05      	adds	r5, r0, #0
  363c5a:	6810      	ldr	r0, [r2, #0]
  363c5c:	4699      	mov	r9, r3
  363c5e:	1c14      	adds	r4, r2, #0
  363c60:	1c0f      	adds	r7, r1, #0
  363c62:	f71b e896 	blx	27ed90 <_stack+0x1fed90>
  363c66:	1c31      	adds	r1, r6, #0
  363c68:	f71b ea90 	blx	27f18c <_stack+0x1ff18c>
  363c6c:	9003      	str	r0, [sp, #12]
  363c6e:	692a      	ldr	r2, [r5, #16]
  363c70:	6860      	ldr	r0, [r4, #4]
  363c72:	4690      	mov	r8, r2
  363c74:	f71b e88c 	blx	27ed90 <_stack+0x1fed90>
  363c78:	4641      	mov	r1, r8
  363c7a:	f71b ea88 	blx	27f18c <_stack+0x1ff18c>
  363c7e:	9002      	str	r0, [sp, #8]
  363c80:	68a0      	ldr	r0, [r4, #8]
  363c82:	f71b e886 	blx	27ed90 <_stack+0x1fed90>
  363c86:	1c01      	adds	r1, r0, #0
  363c88:	1c30      	adds	r0, r6, #0
  363c8a:	f71b ea80 	blx	27f18c <_stack+0x1ff18c>
  363c8e:	1c06      	adds	r6, r0, #0
  363c90:	68e0      	ldr	r0, [r4, #12]
  363c92:	f71b e87e 	blx	27ed90 <_stack+0x1fed90>
  363c96:	1c01      	adds	r1, r0, #0
  363c98:	4640      	mov	r0, r8
  363c9a:	f71b ea78 	blx	27f18c <_stack+0x1ff18c>
  363c9e:	9001      	str	r0, [sp, #4]
  363ca0:	696b      	ldr	r3, [r5, #20]
  363ca2:	695b      	ldr	r3, [r3, #20]
  363ca4:	4698      	mov	r8, r3
  363ca6:	2b00      	cmp	r3, #0
  363ca8:	d100      	bne.n	363cac <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x64>
  363caa:	e09a      	b.n	363de2 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x19a>
  363cac:	685b      	ldr	r3, [r3, #4]
  363cae:	4642      	mov	r2, r8
  363cb0:	3301      	adds	r3, #1
  363cb2:	6053      	str	r3, [r2, #4]
  363cb4:	9204      	str	r2, [sp, #16]
  363cb6:	6853      	ldr	r3, [r2, #4]
  363cb8:	3301      	adds	r3, #1
  363cba:	6053      	str	r3, [r2, #4]
  363cbc:	2104      	movs	r1, #4
  363cbe:	4640      	mov	r0, r8
  363cc0:	f0c7 fc36 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  363cc4:	aa04      	add	r2, sp, #16
  363cc6:	6050      	str	r0, [r2, #4]
  363cc8:	69ab      	ldr	r3, [r5, #24]
  363cca:	4693      	mov	fp, r2
  363ccc:	005c      	lsls	r4, r3, #1
  363cce:	18e4      	adds	r4, r4, r3
  363cd0:	3306      	adds	r3, #6
  363cd2:	61ab      	str	r3, [r5, #24]
  363cd4:	00e4      	lsls	r4, r4, #3
  363cd6:	1904      	adds	r4, r0, r4
  363cd8:	68f8      	ldr	r0, [r7, #12]
  363cda:	f71b e85a 	blx	27ed90 <_stack+0x1fed90>
  363cde:	1c05      	adds	r5, r0, #0
  363ce0:	68b8      	ldr	r0, [r7, #8]
  363ce2:	f71b e856 	blx	27ed90 <_stack+0x1fed90>
  363ce6:	2300      	movs	r3, #0
  363ce8:	60a3      	str	r3, [r4, #8]
  363cea:	6020      	str	r0, [r4, #0]
  363cec:	6065      	str	r5, [r4, #4]
  363cee:	60e6      	str	r6, [r4, #12]
  363cf0:	9a01      	ldr	r2, [sp, #4]
  363cf2:	1c20      	adds	r0, r4, #0
  363cf4:	4649      	mov	r1, r9
  363cf6:	6122      	str	r2, [r4, #16]
  363cf8:	3014      	adds	r0, #20
  363cfa:	2204      	movs	r2, #4
  363cfc:	469a      	mov	sl, r3
  363cfe:	f71a efd6 	blx	27ecac <_stack+0x1fecac>
  363d02:	6878      	ldr	r0, [r7, #4]
  363d04:	f71b e844 	blx	27ed90 <_stack+0x1fed90>
  363d08:	9000      	str	r0, [sp, #0]
  363d0a:	68b8      	ldr	r0, [r7, #8]
  363d0c:	f71b e840 	blx	27ed90 <_stack+0x1fed90>
  363d10:	61a0      	str	r0, [r4, #24]
  363d12:	9b00      	ldr	r3, [sp, #0]
  363d14:	1c25      	adds	r5, r4, #0
  363d16:	3518      	adds	r5, #24
  363d18:	4652      	mov	r2, sl
  363d1a:	60aa      	str	r2, [r5, #8]
  363d1c:	60ee      	str	r6, [r5, #12]
  363d1e:	606b      	str	r3, [r5, #4]
  363d20:	9b02      	ldr	r3, [sp, #8]
  363d22:	1c20      	adds	r0, r4, #0
  363d24:	4649      	mov	r1, r9
  363d26:	612b      	str	r3, [r5, #16]
  363d28:	2204      	movs	r2, #4
  363d2a:	302c      	adds	r0, #44
  363d2c:	f71a efbe 	blx	27ecac <_stack+0x1fecac>
  363d30:	6838      	ldr	r0, [r7, #0]
  363d32:	f71b e82e 	blx	27ed90 <_stack+0x1fed90>
  363d36:	9000      	str	r0, [sp, #0]
  363d38:	68f8      	ldr	r0, [r7, #12]
  363d3a:	f71b e82a 	blx	27ed90 <_stack+0x1fed90>
  363d3e:	9a00      	ldr	r2, [sp, #0]
  363d40:	1c26      	adds	r6, r4, #0
  363d42:	3630      	adds	r6, #48
  363d44:	4653      	mov	r3, sl
  363d46:	6070      	str	r0, [r6, #4]
  363d48:	60b3      	str	r3, [r6, #8]
  363d4a:	6322      	str	r2, [r4, #48]
  363d4c:	9a03      	ldr	r2, [sp, #12]
  363d4e:	1c20      	adds	r0, r4, #0
  363d50:	4649      	mov	r1, r9
  363d52:	60f2      	str	r2, [r6, #12]
  363d54:	9b01      	ldr	r3, [sp, #4]
  363d56:	2204      	movs	r2, #4
  363d58:	3044      	adds	r0, #68
  363d5a:	6133      	str	r3, [r6, #16]
  363d5c:	f71a efa6 	blx	27ecac <_stack+0x1fecac>
  363d60:	9a00      	ldr	r2, [sp, #0]
  363d62:	1c23      	adds	r3, r4, #0
  363d64:	3348      	adds	r3, #72
  363d66:	64a2      	str	r2, [r4, #72]
  363d68:	6872      	ldr	r2, [r6, #4]
  363d6a:	605a      	str	r2, [r3, #4]
  363d6c:	68b2      	ldr	r2, [r6, #8]
  363d6e:	609a      	str	r2, [r3, #8]
  363d70:	68f2      	ldr	r2, [r6, #12]
  363d72:	60da      	str	r2, [r3, #12]
  363d74:	6932      	ldr	r2, [r6, #16]
  363d76:	611a      	str	r2, [r3, #16]
  363d78:	6972      	ldr	r2, [r6, #20]
  363d7a:	615a      	str	r2, [r3, #20]
  363d7c:	69a2      	ldr	r2, [r4, #24]
  363d7e:	3318      	adds	r3, #24
  363d80:	6622      	str	r2, [r4, #96]
  363d82:	686a      	ldr	r2, [r5, #4]
  363d84:	605a      	str	r2, [r3, #4]
  363d86:	68aa      	ldr	r2, [r5, #8]
  363d88:	609a      	str	r2, [r3, #8]
  363d8a:	68ea      	ldr	r2, [r5, #12]
  363d8c:	60da      	str	r2, [r3, #12]
  363d8e:	692a      	ldr	r2, [r5, #16]
  363d90:	611a      	str	r2, [r3, #16]
  363d92:	696a      	ldr	r2, [r5, #20]
  363d94:	3560      	adds	r5, #96
  363d96:	615a      	str	r2, [r3, #20]
  363d98:	6878      	ldr	r0, [r7, #4]
  363d9a:	f71a effa 	blx	27ed90 <_stack+0x1fed90>
  363d9e:	1c06      	adds	r6, r0, #0
  363da0:	6838      	ldr	r0, [r7, #0]
  363da2:	f71a eff6 	blx	27ed90 <_stack+0x1fed90>
  363da6:	4653      	mov	r3, sl
  363da8:	67a0      	str	r0, [r4, #120]
  363daa:	606e      	str	r6, [r5, #4]
  363dac:	60ab      	str	r3, [r5, #8]
  363dae:	9a03      	ldr	r2, [sp, #12]
  363db0:	1c20      	adds	r0, r4, #0
  363db2:	4649      	mov	r1, r9
  363db4:	60ea      	str	r2, [r5, #12]
  363db6:	9b02      	ldr	r3, [sp, #8]
  363db8:	2204      	movs	r2, #4
  363dba:	308c      	adds	r0, #140
  363dbc:	612b      	str	r3, [r5, #16]
  363dbe:	f71a ef76 	blx	27ecac <_stack+0x1fecac>
  363dc2:	4658      	mov	r0, fp
  363dc4:	f7ff fd64 	bl	363890 <_ZN6glitch5video6detail14SMapBufferBaseINS0_19E_BUFFER_MAP_ACCESSELS3_4EED2Ev>
  363dc8:	4642      	mov	r2, r8
  363dca:	2a00      	cmp	r2, #0
  363dcc:	d002      	beq.n	363dd4 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x18c>
  363dce:	4640      	mov	r0, r8
  363dd0:	f71e f98c 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  363dd4:	b007      	add	sp, #28
  363dd6:	bc3c      	pop	{r2, r3, r4, r5}
  363dd8:	4690      	mov	r8, r2
  363dda:	4699      	mov	r9, r3
  363ddc:	46a2      	mov	sl, r4
  363dde:	46ab      	mov	fp, r5
  363de0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  363de2:	9304      	str	r3, [sp, #16]
  363de4:	e76a      	b.n	363cbc <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE+0x74>
