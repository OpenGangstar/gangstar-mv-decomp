/* _Z15planeBoxOverlapRKN6glitch4core8vector3dIfEES4_S4_
 * planeBoxOverlap(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68253
 * Address: 0x002a3a45  Size: 0x116
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:planeBoxOverlap; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68253
 * Status: analysis listing
 */

002a3a44 <_Z15planeBoxOverlapRKN6glitch4core8vector3dIfEES4_S4_>:
  2a3a44:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a3a46:	465f      	mov	r7, fp
  2a3a48:	4656      	mov	r6, sl
  2a3a4a:	464d      	mov	r5, r9
  2a3a4c:	4644      	mov	r4, r8
  2a3a4e:	b4f0      	push	{r4, r5, r6, r7}
  2a3a50:	b087      	sub	sp, #28
  2a3a52:	2300      	movs	r3, #0
  2a3a54:	af03      	add	r7, sp, #12
  2a3a56:	4693      	mov	fp, r2
  2a3a58:	466a      	mov	r2, sp
  2a3a5a:	4682      	mov	sl, r0
  2a3a5c:	4689      	mov	r9, r1
  2a3a5e:	9303      	str	r3, [sp, #12]
  2a3a60:	607b      	str	r3, [r7, #4]
  2a3a62:	60bb      	str	r3, [r7, #8]
  2a3a64:	46e8      	mov	r8, sp
  2a3a66:	9300      	str	r3, [sp, #0]
  2a3a68:	6053      	str	r3, [r2, #4]
  2a3a6a:	6093      	str	r3, [r2, #8]
  2a3a6c:	2400      	movs	r4, #0
  2a3a6e:	4652      	mov	r2, sl
  2a3a70:	464b      	mov	r3, r9
  2a3a72:	5910      	ldr	r0, [r2, r4]
  2a3a74:	2100      	movs	r1, #0
  2a3a76:	591d      	ldr	r5, [r3, r4]
  2a3a78:	f7da eede 	blx	27e838 <_stack+0x1fe838>
  2a3a7c:	2800      	cmp	r0, #0
  2a3a7e:	d059      	beq.n	2a3b34 <_Z15planeBoxOverlapRKN6glitch4core8vector3dIfEES4_S4_+0xf0>
  2a3a80:	465b      	mov	r3, fp
  2a3a82:	191e      	adds	r6, r3, r4
  2a3a84:	6830      	ldr	r0, [r6, #0]
  2a3a86:	2280      	movs	r2, #128
  2a3a88:	0612      	lsls	r2, r2, #24
  2a3a8a:	1880      	adds	r0, r0, r2
  2a3a8c:	1c29      	adds	r1, r5, #0
  2a3a8e:	f7da ef0a 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3a92:	5138      	str	r0, [r7, r4]
  2a3a94:	6830      	ldr	r0, [r6, #0]
  2a3a96:	1c29      	adds	r1, r5, #0
  2a3a98:	f7da ef04 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3a9c:	4643      	mov	r3, r8
  2a3a9e:	5118      	str	r0, [r3, r4]
  2a3aa0:	3404      	adds	r4, #4
  2a3aa2:	2c0c      	cmp	r4, #12
  2a3aa4:	d1e3      	bne.n	2a3a6e <_Z15planeBoxOverlapRKN6glitch4core8vector3dIfEES4_S4_+0x2a>
  2a3aa6:	4653      	mov	r3, sl
  2a3aa8:	681d      	ldr	r5, [r3, #0]
  2a3aaa:	9903      	ldr	r1, [sp, #12]
  2a3aac:	685e      	ldr	r6, [r3, #4]
  2a3aae:	1c28      	adds	r0, r5, #0
  2a3ab0:	689c      	ldr	r4, [r3, #8]
  2a3ab2:	f7db eb6c 	blx	27f18c <_stack+0x1ff18c>
  2a3ab6:	6879      	ldr	r1, [r7, #4]
  2a3ab8:	4682      	mov	sl, r0
  2a3aba:	1c30      	adds	r0, r6, #0
  2a3abc:	f7db eb66 	blx	27f18c <_stack+0x1ff18c>
  2a3ac0:	1c01      	adds	r1, r0, #0
  2a3ac2:	4650      	mov	r0, sl
  2a3ac4:	f7db ea8a 	blx	27efdc <_stack+0x1fefdc>
  2a3ac8:	68b9      	ldr	r1, [r7, #8]
  2a3aca:	4682      	mov	sl, r0
  2a3acc:	1c20      	adds	r0, r4, #0
  2a3ace:	f7db eb5e 	blx	27f18c <_stack+0x1ff18c>
  2a3ad2:	1c01      	adds	r1, r0, #0
  2a3ad4:	4650      	mov	r0, sl
  2a3ad6:	f7db ea82 	blx	27efdc <_stack+0x1fefdc>
  2a3ada:	2100      	movs	r1, #0
  2a3adc:	f7da eeac 	blx	27e838 <_stack+0x1fe838>
  2a3ae0:	2700      	movs	r7, #0
  2a3ae2:	2800      	cmp	r0, #0
  2a3ae4:	d11e      	bne.n	2a3b24 <_Z15planeBoxOverlapRKN6glitch4core8vector3dIfEES4_S4_+0xe0>
  2a3ae6:	1c28      	adds	r0, r5, #0
  2a3ae8:	9900      	ldr	r1, [sp, #0]
  2a3aea:	f7db eb50 	blx	27f18c <_stack+0x1ff18c>
  2a3aee:	4642      	mov	r2, r8
  2a3af0:	6851      	ldr	r1, [r2, #4]
  2a3af2:	1c05      	adds	r5, r0, #0
  2a3af4:	1c30      	adds	r0, r6, #0
  2a3af6:	f7db eb4a 	blx	27f18c <_stack+0x1ff18c>
  2a3afa:	1c01      	adds	r1, r0, #0
  2a3afc:	1c28      	adds	r0, r5, #0
  2a3afe:	f7db ea6e 	blx	27efdc <_stack+0x1fefdc>
  2a3b02:	4643      	mov	r3, r8
  2a3b04:	6899      	ldr	r1, [r3, #8]
  2a3b06:	1c05      	adds	r5, r0, #0
  2a3b08:	1c20      	adds	r0, r4, #0
  2a3b0a:	f7db eb40 	blx	27f18c <_stack+0x1ff18c>
  2a3b0e:	1c01      	adds	r1, r0, #0
  2a3b10:	1c28      	adds	r0, r5, #0
  2a3b12:	f7db ea64 	blx	27efdc <_stack+0x1fefdc>
  2a3b16:	2100      	movs	r1, #0
  2a3b18:	f7da ef30 	blx	27e97c <_stack+0x1fe97c>
  2a3b1c:	2800      	cmp	r0, #0
  2a3b1e:	d11a      	bne.n	2a3b56 <_Z15planeBoxOverlapRKN6glitch4core8vector3dIfEES4_S4_+0x112>
  2a3b20:	063f      	lsls	r7, r7, #24
  2a3b22:	0e3f      	lsrs	r7, r7, #24
  2a3b24:	b007      	add	sp, #28
  2a3b26:	1c38      	adds	r0, r7, #0
  2a3b28:	bc3c      	pop	{r2, r3, r4, r5}
  2a3b2a:	4690      	mov	r8, r2
  2a3b2c:	4699      	mov	r9, r3
  2a3b2e:	46a2      	mov	sl, r4
  2a3b30:	46ab      	mov	fp, r5
  2a3b32:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a3b34:	465a      	mov	r2, fp
  2a3b36:	1916      	adds	r6, r2, r4
  2a3b38:	6830      	ldr	r0, [r6, #0]
  2a3b3a:	1c29      	adds	r1, r5, #0
  2a3b3c:	f7da eeb2 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3b40:	5138      	str	r0, [r7, r4]
  2a3b42:	6830      	ldr	r0, [r6, #0]
  2a3b44:	2380      	movs	r3, #128
  2a3b46:	061b      	lsls	r3, r3, #24
  2a3b48:	18c0      	adds	r0, r0, r3
  2a3b4a:	1c29      	adds	r1, r5, #0
  2a3b4c:	f7da eeaa 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3b50:	4642      	mov	r2, r8
  2a3b52:	5110      	str	r0, [r2, r4]
  2a3b54:	e7a4      	b.n	2a3aa0 <_Z15planeBoxOverlapRKN6glitch4core8vector3dIfEES4_S4_+0x5c>
  2a3b56:	2701      	movs	r7, #1
  2a3b58:	e7e2      	b.n	2a3b20 <_Z15planeBoxOverlapRKN6glitch4core8vector3dIfEES4_S4_+0xdc>
