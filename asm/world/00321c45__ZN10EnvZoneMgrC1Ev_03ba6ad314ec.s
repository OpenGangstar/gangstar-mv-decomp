/* _ZN10EnvZoneMgrC1Ev
 * EnvZoneMgr::EnvZoneMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72426
 * Address: 0x00321c45  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneMgr
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72426
 * Status: analysis listing
 */

00321c44 <_ZN10EnvZoneMgrC1Ev>:
  321c44:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  321c46:	2300      	movs	r3, #0
  321c48:	4d0f      	ldr	r5, [pc, #60]	(321c88 <_ZN10EnvZoneMgrC1Ev+0x44>)
  321c4a:	6203      	str	r3, [r0, #32]
  321c4c:	6243      	str	r3, [r0, #36]
  321c4e:	6283      	str	r3, [r0, #40]
  321c50:	4b0e      	ldr	r3, [pc, #56]	(321c8c <_ZN10EnvZoneMgrC1Ev+0x48>)
  321c52:	447d      	add	r5, pc
  321c54:	2600      	movs	r6, #0
  321c56:	58eb      	ldr	r3, [r5, r3]
  321c58:	6146      	str	r6, [r0, #20]
  321c5a:	6186      	str	r6, [r0, #24]
  321c5c:	61c6      	str	r6, [r0, #28]
  321c5e:	6018      	str	r0, [r3, #0]
  321c60:	1c04      	adds	r4, r0, #0
  321c62:	f7ff fc5b 	bl	32151c <_ZN10EnvZoneMgr5ResetEv>
  321c66:	490a      	ldr	r1, [pc, #40]	(321c90 <_ZN10EnvZoneMgrC1Ev+0x4c>)
  321c68:	22df      	movs	r2, #223
  321c6a:	2301      	movs	r3, #1
  321c6c:	1869      	adds	r1, r5, r1
  321c6e:	207c      	movs	r0, #124
  321c70:	f75f fc56 	bl	281520 <_Z11CustomAllocjPKcii>
  321c74:	1c07      	adds	r7, r0, #0
  321c76:	f7ff ff2b 	bl	321ad0 <_ZN12EnvZoneTweakC1Ev>
  321c7a:	4b06      	ldr	r3, [pc, #24]	(321c94 <_ZN10EnvZoneMgrC1Ev+0x50>)
  321c7c:	1c20      	adds	r0, r4, #0
  321c7e:	58eb      	ldr	r3, [r5, r3]
  321c80:	601f      	str	r7, [r3, #0]
  321c82:	7426      	strb	r6, [r4, #16]
  321c84:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  321c86:	46c0      	nop			(mov r8, r8)
  321c88:	00351f32 	.word	0x00351f32
  321c8c:	00001184 	.word	0x00001184
  321c90:	fff49dd4 	.word	0xfff49dd4
  321c94:	000018c0 	.word	0x000018c0
