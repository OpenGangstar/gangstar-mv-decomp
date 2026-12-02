/* _ZN8TrailMgr14AllocTrailListEPP5Traili
 * TrailMgr::AllocTrailList(Trail**, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61897
 * Address: 0x002e2b0d  Size: 0xd8
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TrailMgr
 * Source file candidate: TrailMgr.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61897
 * Status: analysis listing
 */

002e2b0c <_ZN8TrailMgr14AllocTrailListEPP5Traili>:
  2e2b0c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e2b0e:	465f      	mov	r7, fp
  2e2b10:	4656      	mov	r6, sl
  2e2b12:	464d      	mov	r5, r9
  2e2b14:	4644      	mov	r4, r8
  2e2b16:	b4f0      	push	{r4, r5, r6, r7}
  2e2b18:	b085      	sub	sp, #20
  2e2b1a:	27b4      	movs	r7, #180
  2e2b1c:	9103      	str	r1, [sp, #12]
  2e2b1e:	9201      	str	r2, [sp, #4]
  2e2b20:	007f      	lsls	r7, r7, #1
  2e2b22:	1c03      	adds	r3, r0, #0
  2e2b24:	59c0      	ldr	r0, [r0, r7]
  2e2b26:	2100      	movs	r1, #0
  2e2b28:	468c      	mov	ip, r1
  2e2b2a:	2800      	cmp	r0, #0
  2e2b2c:	dd15      	ble.n	2e2b5a <_ZN8TrailMgr14AllocTrailListEPP5Traili+0x4e>
  2e2b2e:	22b2      	movs	r2, #178
  2e2b30:	0052      	lsls	r2, r2, #1
  2e2b32:	2658      	movs	r6, #88
  2e2b34:	2101      	movs	r1, #1
  2e2b36:	189c      	adds	r4, r3, r2
  2e2b38:	1c1d      	adds	r5, r3, #0
  2e2b3a:	2000      	movs	r0, #0
  2e2b3c:	46b2      	mov	sl, r6
  2e2b3e:	4688      	mov	r8, r1
  2e2b40:	7826      	ldrb	r6, [r4, #0]
  2e2b42:	2e00      	cmp	r6, #0
  2e2b44:	d103      	bne.n	2e2b4e <_ZN8TrailMgr14AllocTrailListEPP5Traili+0x42>
  2e2b46:	6aae      	ldr	r6, [r5, #40]
  2e2b48:	69b6      	ldr	r6, [r6, #24]
  2e2b4a:	2e00      	cmp	r6, #0
  2e2b4c:	dd33      	ble.n	2e2bb6 <_ZN8TrailMgr14AllocTrailListEPP5Traili+0xaa>
  2e2b4e:	59de      	ldr	r6, [r3, r7]
  2e2b50:	3001      	adds	r0, #1
  2e2b52:	3401      	adds	r4, #1
  2e2b54:	3558      	adds	r5, #88
  2e2b56:	4286      	cmp	r6, r0
  2e2b58:	dcf2      	bgt.n	2e2b40 <_ZN8TrailMgr14AllocTrailListEPP5Traili+0x34>
  2e2b5a:	9901      	ldr	r1, [sp, #4]
  2e2b5c:	2001      	movs	r0, #1
  2e2b5e:	458c      	cmp	ip, r1
  2e2b60:	d022      	beq.n	2e2ba8 <_ZN8TrailMgr14AllocTrailListEPP5Traili+0x9c>
  2e2b62:	20b4      	movs	r0, #180
  2e2b64:	0040      	lsls	r0, r0, #1
  2e2b66:	581f      	ldr	r7, [r3, r0]
  2e2b68:	1e0a      	subs	r2, r1, #0
  2e2b6a:	dd1c      	ble.n	2e2ba6 <_ZN8TrailMgr14AllocTrailListEPP5Traili+0x9a>
  2e2b6c:	2f00      	cmp	r7, #0
  2e2b6e:	dd1a      	ble.n	2e2ba6 <_ZN8TrailMgr14AllocTrailListEPP5Traili+0x9a>
  2e2b70:	9c03      	ldr	r4, [sp, #12]
  2e2b72:	6825      	ldr	r5, [r4, #0]
  2e2b74:	2d00      	cmp	r5, #0
  2e2b76:	d016      	beq.n	2e2ba6 <_ZN8TrailMgr14AllocTrailListEPP5Traili+0x9a>
  2e2b78:	2400      	movs	r4, #0
  2e2b7a:	2658      	movs	r6, #88
  2e2b7c:	2000      	movs	r0, #0
  2e2b7e:	46b4      	mov	ip, r6
  2e2b80:	46a0      	mov	r8, r4
  2e2b82:	e006      	b.n	2e2b92 <_ZN8TrailMgr14AllocTrailListEPP5Traili+0x86>
  2e2b84:	42b8      	cmp	r0, r7
  2e2b86:	da0e      	bge.n	2e2ba6 <_ZN8TrailMgr14AllocTrailListEPP5Traili+0x9a>
  2e2b88:	9e03      	ldr	r6, [sp, #12]
  2e2b8a:	00a5      	lsls	r5, r4, #2
  2e2b8c:	59ad      	ldr	r5, [r5, r6]
  2e2b8e:	2d00      	cmp	r5, #0
  2e2b90:	d009      	beq.n	2e2ba6 <_ZN8TrailMgr14AllocTrailListEPP5Traili+0x9a>
  2e2b92:	4666      	mov	r6, ip
  2e2b94:	4346      	muls	r6, r0
  2e2b96:	199e      	adds	r6, r3, r6
  2e2b98:	3604      	adds	r6, #4
  2e2b9a:	42b5      	cmp	r5, r6
  2e2b9c:	d01b      	beq.n	2e2bd6 <_ZN8TrailMgr14AllocTrailListEPP5Traili+0xca>
  2e2b9e:	9a01      	ldr	r2, [sp, #4]
  2e2ba0:	3001      	adds	r0, #1
  2e2ba2:	4294      	cmp	r4, r2
  2e2ba4:	dbee      	blt.n	2e2b84 <_ZN8TrailMgr14AllocTrailListEPP5Traili+0x78>
  2e2ba6:	2000      	movs	r0, #0
  2e2ba8:	b005      	add	sp, #20
  2e2baa:	bc3c      	pop	{r2, r3, r4, r5}
  2e2bac:	4690      	mov	r8, r2
  2e2bae:	4699      	mov	r9, r3
  2e2bb0:	46a2      	mov	sl, r4
  2e2bb2:	46ab      	mov	fp, r5
  2e2bb4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e2bb6:	4656      	mov	r6, sl
  2e2bb8:	4346      	muls	r6, r0
  2e2bba:	2104      	movs	r1, #4
  2e2bbc:	46b1      	mov	r9, r6
  2e2bbe:	4499      	add	r9, r3
  2e2bc0:	9e03      	ldr	r6, [sp, #12]
  2e2bc2:	4662      	mov	r2, ip
  2e2bc4:	4489      	add	r9, r1
  2e2bc6:	0092      	lsls	r2, r2, #2
  2e2bc8:	4649      	mov	r1, r9
  2e2bca:	5191      	str	r1, [r2, r6]
  2e2bcc:	4642      	mov	r2, r8
  2e2bce:	2601      	movs	r6, #1
  2e2bd0:	7022      	strb	r2, [r4, #0]
  2e2bd2:	44b4      	add	ip, r6
  2e2bd4:	e7bb      	b.n	2e2b4e <_ZN8TrailMgr14AllocTrailListEPP5Traili+0x42>
  2e2bd6:	181d      	adds	r5, r3, r0
  2e2bd8:	3565      	adds	r5, #101
  2e2bda:	35ff      	adds	r5, #255
  2e2bdc:	4641      	mov	r1, r8
  2e2bde:	7029      	strb	r1, [r5, #0]
  2e2be0:	3401      	adds	r4, #1
  2e2be2:	e7dc      	b.n	2e2b9e <_ZN8TrailMgr14AllocTrailListEPP5Traili+0x92>
