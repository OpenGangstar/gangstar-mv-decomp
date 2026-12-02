/* _ZN10EnvZoneMgrC2Ev
 * EnvZoneMgr::EnvZoneMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54940
 * Address: 0x00321c99  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneMgr
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54940
 * Status: analysis listing
 */

00321c98 <_ZN10EnvZoneMgrC2Ev>:
  321c98:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  321c9a:	2300      	movs	r3, #0
  321c9c:	4d0f      	ldr	r5, [pc, #60]	(321cdc <_ZN10EnvZoneMgrC2Ev+0x44>)
  321c9e:	6203      	str	r3, [r0, #32]
  321ca0:	6243      	str	r3, [r0, #36]
  321ca2:	6283      	str	r3, [r0, #40]
  321ca4:	4b0e      	ldr	r3, [pc, #56]	(321ce0 <_ZN10EnvZoneMgrC2Ev+0x48>)
  321ca6:	447d      	add	r5, pc
  321ca8:	2600      	movs	r6, #0
  321caa:	58eb      	ldr	r3, [r5, r3]
  321cac:	6146      	str	r6, [r0, #20]
  321cae:	6186      	str	r6, [r0, #24]
  321cb0:	61c6      	str	r6, [r0, #28]
  321cb2:	6018      	str	r0, [r3, #0]
  321cb4:	1c04      	adds	r4, r0, #0
  321cb6:	f7ff fc31 	bl	32151c <_ZN10EnvZoneMgr5ResetEv>
  321cba:	490a      	ldr	r1, [pc, #40]	(321ce4 <_ZN10EnvZoneMgrC2Ev+0x4c>)
  321cbc:	22df      	movs	r2, #223
  321cbe:	2301      	movs	r3, #1
  321cc0:	1869      	adds	r1, r5, r1
  321cc2:	207c      	movs	r0, #124
  321cc4:	f75f fc2c 	bl	281520 <_Z11CustomAllocjPKcii>
  321cc8:	1c07      	adds	r7, r0, #0
  321cca:	f7ff ff01 	bl	321ad0 <_ZN12EnvZoneTweakC1Ev>
  321cce:	4b06      	ldr	r3, [pc, #24]	(321ce8 <_ZN10EnvZoneMgrC2Ev+0x50>)
  321cd0:	1c20      	adds	r0, r4, #0
  321cd2:	58eb      	ldr	r3, [r5, r3]
  321cd4:	601f      	str	r7, [r3, #0]
  321cd6:	7426      	strb	r6, [r4, #16]
  321cd8:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  321cda:	46c0      	nop			(mov r8, r8)
  321cdc:	00351ede 	.word	0x00351ede
  321ce0:	00001184 	.word	0x00001184
  321ce4:	fff49dd4 	.word	0xfff49dd4
  321ce8:	000018c0 	.word	0x000018c0
