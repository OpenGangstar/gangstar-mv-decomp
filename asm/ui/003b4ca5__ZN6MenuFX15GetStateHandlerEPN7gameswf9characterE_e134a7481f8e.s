/* _ZN6MenuFX15GetStateHandlerEPN7gameswf9characterE
 * MenuFX::GetStateHandler(gameswf::character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53877
 * Address: 0x003b4ca5  Size: 0xca
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53877
 * Status: analysis listing
 */

003b4ca4 <_ZN6MenuFX15GetStateHandlerEPN7gameswf9characterE>:
  3b4ca4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3b4ca6:	465f      	mov	r7, fp
  3b4ca8:	4656      	mov	r6, sl
  3b4caa:	464d      	mov	r5, r9
  3b4cac:	4644      	mov	r4, r8
  3b4cae:	b4f0      	push	{r4, r5, r6, r7}
  3b4cb0:	238c      	movs	r3, #140
  3b4cb2:	005b      	lsls	r3, r3, #1
  3b4cb4:	58c3      	ldr	r3, [r0, r3]
  3b4cb6:	1c06      	adds	r6, r0, #0
  3b4cb8:	4689      	mov	r9, r1
  3b4cba:	3b01      	subs	r3, #1
  3b4cbc:	469b      	mov	fp, r3
  3b4cbe:	d452      	bmi.n	3b4d66 <_ZN6MenuFX15GetStateHandlerEPN7gameswf9characterE+0xc2>
  3b4cc0:	465a      	mov	r2, fp
  3b4cc2:	0092      	lsls	r2, r2, #2
  3b4cc4:	278a      	movs	r7, #138
  3b4cc6:	2300      	movs	r3, #0
  3b4cc8:	4690      	mov	r8, r2
  3b4cca:	007f      	lsls	r7, r7, #1
  3b4ccc:	469a      	mov	sl, r3
  3b4cce:	464c      	mov	r4, r9
  3b4cd0:	2c00      	cmp	r4, #0
  3b4cd2:	d041      	beq.n	3b4d58 <_ZN6MenuFX15GetStateHandlerEPN7gameswf9characterE+0xb4>
  3b4cd4:	59f3      	ldr	r3, [r6, r7]
  3b4cd6:	4642      	mov	r2, r8
  3b4cd8:	589d      	ldr	r5, [r3, r2]
  3b4cda:	6ceb      	ldr	r3, [r5, #76]
  3b4cdc:	2b00      	cmp	r3, #0
  3b4cde:	d003      	beq.n	3b4ce8 <_ZN6MenuFX15GetStateHandlerEPN7gameswf9characterE+0x44>
  3b4ce0:	6ca8      	ldr	r0, [r5, #72]
  3b4ce2:	7902      	ldrb	r2, [r0, #4]
  3b4ce4:	2a00      	cmp	r2, #0
  3b4ce6:	d013      	beq.n	3b4d10 <_ZN6MenuFX15GetStateHandlerEPN7gameswf9characterE+0x6c>
  3b4ce8:	42a3      	cmp	r3, r4
  3b4cea:	d01f      	beq.n	3b4d2c <_ZN6MenuFX15GetStateHandlerEPN7gameswf9characterE+0x88>
  3b4cec:	6c23      	ldr	r3, [r4, #64]
  3b4cee:	2b00      	cmp	r3, #0
  3b4cf0:	d032      	beq.n	3b4d58 <_ZN6MenuFX15GetStateHandlerEPN7gameswf9characterE+0xb4>
  3b4cf2:	6be0      	ldr	r0, [r4, #60]
  3b4cf4:	7902      	ldrb	r2, [r0, #4]
  3b4cf6:	2a00      	cmp	r2, #0
  3b4cf8:	d023      	beq.n	3b4d42 <_ZN6MenuFX15GetStateHandlerEPN7gameswf9characterE+0x9e>
  3b4cfa:	1c1c      	adds	r4, r3, #0
  3b4cfc:	59f3      	ldr	r3, [r6, r7]
  3b4cfe:	4642      	mov	r2, r8
  3b4d00:	589d      	ldr	r5, [r3, r2]
  3b4d02:	6ceb      	ldr	r3, [r5, #76]
  3b4d04:	2b00      	cmp	r3, #0
  3b4d06:	d0ef      	beq.n	3b4ce8 <_ZN6MenuFX15GetStateHandlerEPN7gameswf9characterE+0x44>
  3b4d08:	6ca8      	ldr	r0, [r5, #72]
  3b4d0a:	7902      	ldrb	r2, [r0, #4]
  3b4d0c:	2a00      	cmp	r2, #0
  3b4d0e:	d1eb      	bne.n	3b4ce8 <_ZN6MenuFX15GetStateHandlerEPN7gameswf9characterE+0x44>
  3b4d10:	6803      	ldr	r3, [r0, #0]
  3b4d12:	3b01      	subs	r3, #1
  3b4d14:	6003      	str	r3, [r0, #0]
  3b4d16:	2b00      	cmp	r3, #0
  3b4d18:	d102      	bne.n	3b4d20 <_ZN6MenuFX15GetStateHandlerEPN7gameswf9characterE+0x7c>
  3b4d1a:	2100      	movs	r1, #0
  3b4d1c:	f7c2 fda2 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b4d20:	4653      	mov	r3, sl
  3b4d22:	64ab      	str	r3, [r5, #72]
  3b4d24:	64eb      	str	r3, [r5, #76]
  3b4d26:	2300      	movs	r3, #0
  3b4d28:	42a3      	cmp	r3, r4
  3b4d2a:	d1df      	bne.n	3b4cec <_ZN6MenuFX15GetStateHandlerEPN7gameswf9characterE+0x48>
  3b4d2c:	238a      	movs	r3, #138
  3b4d2e:	005b      	lsls	r3, r3, #1
  3b4d30:	58f3      	ldr	r3, [r6, r3]
  3b4d32:	4642      	mov	r2, r8
  3b4d34:	5898      	ldr	r0, [r3, r2]
  3b4d36:	bc3c      	pop	{r2, r3, r4, r5}
  3b4d38:	4690      	mov	r8, r2
  3b4d3a:	4699      	mov	r9, r3
  3b4d3c:	46a2      	mov	sl, r4
  3b4d3e:	46ab      	mov	fp, r5
  3b4d40:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3b4d42:	6803      	ldr	r3, [r0, #0]
  3b4d44:	3b01      	subs	r3, #1
  3b4d46:	6003      	str	r3, [r0, #0]
  3b4d48:	2b00      	cmp	r3, #0
  3b4d4a:	d102      	bne.n	3b4d52 <_ZN6MenuFX15GetStateHandlerEPN7gameswf9characterE+0xae>
  3b4d4c:	2100      	movs	r1, #0
  3b4d4e:	f7c2 fd89 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b4d52:	4653      	mov	r3, sl
  3b4d54:	63e3      	str	r3, [r4, #60]
  3b4d56:	6423      	str	r3, [r4, #64]
  3b4d58:	2204      	movs	r2, #4
  3b4d5a:	4252      	negs	r2, r2
  3b4d5c:	465b      	mov	r3, fp
  3b4d5e:	4490      	add	r8, r2
  3b4d60:	3b01      	subs	r3, #1
  3b4d62:	469b      	mov	fp, r3
  3b4d64:	d5b3      	bpl.n	3b4cce <_ZN6MenuFX15GetStateHandlerEPN7gameswf9characterE+0x2a>
  3b4d66:	1c30      	adds	r0, r6, #0
  3b4d68:	f7fb fef2 	bl	3b0b50 <_ZN6MenuFX15GetCurrentStateEv>
  3b4d6c:	e7e3      	b.n	3b4d36 <_ZN6MenuFX15GetStateHandlerEPN7gameswf9characterE+0x92>
