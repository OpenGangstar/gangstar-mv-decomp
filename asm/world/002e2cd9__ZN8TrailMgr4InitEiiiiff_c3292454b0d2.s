/* _ZN8TrailMgr4InitEiiiiff
 * TrailMgr::Init(int, int, int, int, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57543
 * Address: 0x002e2cd9  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TrailMgr
 * Source file candidate: TrailMgr.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57543
 * Status: analysis listing
 */

002e2cd8 <_ZN8TrailMgr4InitEiiiiff>:
  2e2cd8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e2cda:	465f      	mov	r7, fp
  2e2cdc:	4656      	mov	r6, sl
  2e2cde:	464d      	mov	r5, r9
  2e2ce0:	4644      	mov	r4, r8
  2e2ce2:	b4f0      	push	{r4, r5, r6, r7}
  2e2ce4:	b083      	sub	sp, #12
  2e2ce6:	4690      	mov	r8, r2
  2e2ce8:	9a0c      	ldr	r2, [sp, #48]
  2e2cea:	1c1f      	adds	r7, r3, #0
  2e2cec:	9b0e      	ldr	r3, [sp, #56]
  2e2cee:	4693      	mov	fp, r2
  2e2cf0:	26b4      	movs	r6, #180
  2e2cf2:	22b2      	movs	r2, #178
  2e2cf4:	469a      	mov	sl, r3
  2e2cf6:	0052      	lsls	r2, r2, #1
  2e2cf8:	2304      	movs	r3, #4
  2e2cfa:	0076      	lsls	r6, r6, #1
  2e2cfc:	5183      	str	r3, [r0, r6]
  2e2cfe:	1883      	adds	r3, r0, r2
  2e2d00:	2200      	movs	r2, #0
  2e2d02:	601a      	str	r2, [r3, #0]
  2e2d04:	23b8      	movs	r3, #184
  2e2d06:	005b      	lsls	r3, r3, #1
  2e2d08:	50c7      	str	r7, [r0, r3]
  2e2d0a:	23b6      	movs	r3, #182
  2e2d0c:	005b      	lsls	r3, r3, #1
  2e2d0e:	4652      	mov	r2, sl
  2e2d10:	50c2      	str	r2, [r0, r3]
  2e2d12:	2358      	movs	r3, #88
  2e2d14:	1c05      	adds	r5, r0, #0
  2e2d16:	2400      	movs	r4, #0
  2e2d18:	4699      	mov	r9, r3
  2e2d1a:	e003      	b.n	2e2d24 <_ZN8TrailMgr4InitEiiiiff+0x4c>
  2e2d1c:	59ab      	ldr	r3, [r5, r6]
  2e2d1e:	3401      	adds	r4, #1
  2e2d20:	42a3      	cmp	r3, r4
  2e2d22:	dd15      	ble.n	2e2d50 <_ZN8TrailMgr4InitEiiiiff+0x78>
  2e2d24:	4648      	mov	r0, r9
  2e2d26:	4360      	muls	r0, r4
  2e2d28:	9a0d      	ldr	r2, [sp, #52]
  2e2d2a:	4653      	mov	r3, sl
  2e2d2c:	1828      	adds	r0, r5, r0
  2e2d2e:	9200      	str	r2, [sp, #0]
  2e2d30:	9301      	str	r3, [sp, #4]
  2e2d32:	3004      	adds	r0, #4
  2e2d34:	4641      	mov	r1, r8
  2e2d36:	1c3a      	adds	r2, r7, #0
  2e2d38:	465b      	mov	r3, fp
  2e2d3a:	f7ff fe45 	bl	2e29c8 <_ZN5Trail4InitEiiiff>
  2e2d3e:	2800      	cmp	r0, #0
  2e2d40:	d1ec      	bne.n	2e2d1c <_ZN8TrailMgr4InitEiiiiff+0x44>
  2e2d42:	b003      	add	sp, #12
  2e2d44:	bc3c      	pop	{r2, r3, r4, r5}
  2e2d46:	4690      	mov	r8, r2
  2e2d48:	4699      	mov	r9, r3
  2e2d4a:	46a2      	mov	sl, r4
  2e2d4c:	46ab      	mov	fp, r5
  2e2d4e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e2d50:	2001      	movs	r0, #1
  2e2d52:	e7f6      	b.n	2e2d42 <_ZN8TrailMgr4InitEiiiiff+0x6a>
