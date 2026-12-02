/* _Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_
 * find_range(std::vector<float, GameAllocator<float> > const&, float const&, unsigned int, unsigned int, unsigned int&, unsigned int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62048
 * Address: 0x00326c95  Size: 0x102
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:find_range; source-marker subsystem differs:world
 * Source file candidate: Path.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62048
 * Status: analysis listing
 */

00326c94 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_>:
  326c94:	b5f0      	push	{r4, r5, r6, r7, lr}
  326c96:	465f      	mov	r7, fp
  326c98:	4656      	mov	r6, sl
  326c9a:	464d      	mov	r5, r9
  326c9c:	4644      	mov	r4, r8
  326c9e:	b4f0      	push	{r4, r5, r6, r7}
  326ca0:	b083      	sub	sp, #12
  326ca2:	1c15      	adds	r5, r2, #0
  326ca4:	9a0c      	ldr	r2, [sp, #48]
  326ca6:	9000      	str	r0, [sp, #0]
  326ca8:	9101      	str	r1, [sp, #4]
  326caa:	1c1e      	adds	r6, r3, #0
  326cac:	4693      	mov	fp, r2
  326cae:	465b      	mov	r3, fp
  326cb0:	601d      	str	r5, [r3, #0]
  326cb2:	9a0d      	ldr	r2, [sp, #52]
  326cb4:	6016      	str	r6, [r2, #0]
  326cb6:	42b5      	cmp	r5, r6
  326cb8:	d230      	bcs.n	326d1c <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0x88>
  326cba:	9b00      	ldr	r3, [sp, #0]
  326cbc:	681f      	ldr	r7, [r3, #0]
  326cbe:	00ab      	lsls	r3, r5, #2
  326cc0:	59db      	ldr	r3, [r3, r7]
  326cc2:	4699      	mov	r9, r3
  326cc4:	00b3      	lsls	r3, r6, #2
  326cc6:	59db      	ldr	r3, [r3, r7]
  326cc8:	469a      	mov	sl, r3
  326cca:	1b73      	subs	r3, r6, r5
  326ccc:	2b01      	cmp	r3, #1
  326cce:	d03a      	beq.n	326d46 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0xb2>
  326cd0:	9a01      	ldr	r2, [sp, #4]
  326cd2:	6814      	ldr	r4, [r2, #0]
  326cd4:	4648      	mov	r0, r9
  326cd6:	1c21      	adds	r1, r4, #0
  326cd8:	f757 ee50 	blx	27e97c <_stack+0x1fe97c>
  326cdc:	2800      	cmp	r0, #0
  326cde:	d146      	bne.n	326d6e <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0xda>
  326ce0:	4650      	mov	r0, sl
  326ce2:	1c21      	adds	r1, r4, #0
  326ce4:	f758 e872 	blx	27edcc <_stack+0x1fedcc>
  326ce8:	2800      	cmp	r0, #0
  326cea:	d151      	bne.n	326d90 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0xfc>
  326cec:	1973      	adds	r3, r6, r5
  326cee:	085b      	lsrs	r3, r3, #1
  326cf0:	4698      	mov	r8, r3
  326cf2:	009b      	lsls	r3, r3, #2
  326cf4:	59df      	ldr	r7, [r3, r7]
  326cf6:	1c21      	adds	r1, r4, #0
  326cf8:	1c38      	adds	r0, r7, #0
  326cfa:	f757 ed9e 	blx	27e838 <_stack+0x1fe838>
  326cfe:	2800      	cmp	r0, #0
  326d00:	d013      	beq.n	326d2a <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0x96>
  326d02:	4648      	mov	r0, r9
  326d04:	1c21      	adds	r1, r4, #0
  326d06:	f757 ef6c 	blx	27ebe0 <_stack+0x1febe0>
  326d0a:	2800      	cmp	r0, #0
  326d0c:	d00d      	beq.n	326d2a <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0x96>
  326d0e:	465b      	mov	r3, fp
  326d10:	601d      	str	r5, [r3, #0]
  326d12:	9a0d      	ldr	r2, [sp, #52]
  326d14:	4646      	mov	r6, r8
  326d16:	6016      	str	r6, [r2, #0]
  326d18:	42b5      	cmp	r5, r6
  326d1a:	d3ce      	bcc.n	326cba <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0x26>
  326d1c:	b003      	add	sp, #12
  326d1e:	bc3c      	pop	{r2, r3, r4, r5}
  326d20:	4690      	mov	r8, r2
  326d22:	4699      	mov	r9, r3
  326d24:	46a2      	mov	sl, r4
  326d26:	46ab      	mov	fp, r5
  326d28:	bdf0      	pop	{r4, r5, r6, r7, pc}
  326d2a:	1c38      	adds	r0, r7, #0
  326d2c:	1c21      	adds	r1, r4, #0
  326d2e:	f757 ef58 	blx	27ebe0 <_stack+0x1febe0>
  326d32:	2800      	cmp	r0, #0
  326d34:	d020      	beq.n	326d78 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0xe4>
  326d36:	4650      	mov	r0, sl
  326d38:	1c21      	adds	r1, r4, #0
  326d3a:	f757 ed7e 	blx	27e838 <_stack+0x1fe838>
  326d3e:	2800      	cmp	r0, #0
  326d40:	d01a      	beq.n	326d78 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0xe4>
  326d42:	4645      	mov	r5, r8
  326d44:	e7b3      	b.n	326cae <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0x1a>
  326d46:	9b01      	ldr	r3, [sp, #4]
  326d48:	4649      	mov	r1, r9
  326d4a:	681c      	ldr	r4, [r3, #0]
  326d4c:	1c20      	adds	r0, r4, #0
  326d4e:	f757 ed74 	blx	27e838 <_stack+0x1fe838>
  326d52:	2800      	cmp	r0, #0
  326d54:	d0be      	beq.n	326cd4 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0x40>
  326d56:	4650      	mov	r0, sl
  326d58:	1c21      	adds	r1, r4, #0
  326d5a:	f757 ed6e 	blx	27e838 <_stack+0x1fe838>
  326d5e:	2800      	cmp	r0, #0
  326d60:	d1dc      	bne.n	326d1c <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0x88>
  326d62:	4648      	mov	r0, r9
  326d64:	1c21      	adds	r1, r4, #0
  326d66:	f757 ee0a 	blx	27e97c <_stack+0x1fe97c>
  326d6a:	2800      	cmp	r0, #0
  326d6c:	d0b8      	beq.n	326ce0 <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0x4c>
  326d6e:	465a      	mov	r2, fp
  326d70:	6813      	ldr	r3, [r2, #0]
  326d72:	9a0d      	ldr	r2, [sp, #52]
  326d74:	6013      	str	r3, [r2, #0]
  326d76:	e7d1      	b.n	326d1c <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0x88>
  326d78:	1c20      	adds	r0, r4, #0
  326d7a:	1c39      	adds	r1, r7, #0
  326d7c:	f757 ec00 	blx	27e580 <_stack+0x1fe580>
  326d80:	2800      	cmp	r0, #0
  326d82:	d0cb      	beq.n	326d1c <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0x88>
  326d84:	9b0d      	ldr	r3, [sp, #52]
  326d86:	4642      	mov	r2, r8
  326d88:	601a      	str	r2, [r3, #0]
  326d8a:	465b      	mov	r3, fp
  326d8c:	601a      	str	r2, [r3, #0]
  326d8e:	e7c5      	b.n	326d1c <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0x88>
  326d90:	465b      	mov	r3, fp
  326d92:	601e      	str	r6, [r3, #0]
  326d94:	e7c2      	b.n	326d1c <_Z10find_rangeRKSt6vectorIf13GameAllocatorIfEERKfjjRjS7_+0x88>
