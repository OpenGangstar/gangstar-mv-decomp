/* __tcf_1
 * __tcf_1
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11802
 * Address: 0x0030ccfd  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:Character.cpp
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: (11659, 'Character.cpp')
 * Alias local source evidence: [(11659, 'Character.cpp')]
 * Alias symbol indices: 11802
 * Status: analysis listing
 */

0030ccfc <__tcf_1>:
  30ccfc:	b570      	push	{r4, r5, r6, lr}
  30ccfe:	4b0a      	ldr	r3, [pc, #40]	(30cd28 <__tcf_1+0x2c>)
  30cd00:	4d0a      	ldr	r5, [pc, #40]	(30cd2c <__tcf_1+0x30>)
  30cd02:	447b      	add	r3, pc
  30cd04:	595d      	ldr	r5, [r3, r5]
  30cd06:	1c2c      	adds	r4, r5, #0
  30cd08:	3424      	adds	r4, #36
  30cd0a:	3d0c      	subs	r5, #12
  30cd0c:	6821      	ldr	r1, [r4, #0]
  30cd0e:	2900      	cmp	r1, #0
  30cd10:	d006      	beq.n	30cd20 <__tcf_1+0x24>
  30cd12:	68a2      	ldr	r2, [r4, #8]
  30cd14:	1c20      	adds	r0, r4, #0
  30cd16:	3008      	adds	r0, #8
  30cd18:	1a52      	subs	r2, r2, r1
  30cd1a:	1092      	asrs	r2, r2, #2
  30cd1c:	f7ff ffe2 	bl	30cce4 <_ZNSaIP12AllInOneInfoE10deallocateEPS0_j>
  30cd20:	3c0c      	subs	r4, #12
  30cd22:	42ac      	cmp	r4, r5
  30cd24:	d1f2      	bne.n	30cd0c <__tcf_1+0x10>
  30cd26:	bd70      	pop	{r4, r5, r6, pc}
  30cd28:	00366e82 	.word	0x00366e82
  30cd2c:	00000f48 	.word	0x00000f48
