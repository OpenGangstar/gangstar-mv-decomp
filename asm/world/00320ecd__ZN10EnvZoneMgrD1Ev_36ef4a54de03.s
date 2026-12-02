/* _ZN10EnvZoneMgrD1Ev
 * EnvZoneMgr::~EnvZoneMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51504
 * Address: 0x00320ecd  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneMgr
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51504
 * Status: analysis listing
 */

00320ecc <_ZN10EnvZoneMgrD1Ev>:
  320ecc:	b570      	push	{r4, r5, r6, lr}
  320ece:	4c0c      	ldr	r4, [pc, #48]	(320f00 <_ZN10EnvZoneMgrD1Ev+0x34>)
  320ed0:	4e0c      	ldr	r6, [pc, #48]	(320f04 <_ZN10EnvZoneMgrD1Ev+0x38>)
  320ed2:	1c05      	adds	r5, r0, #0
  320ed4:	447c      	add	r4, pc
  320ed6:	59a3      	ldr	r3, [r4, r6]
  320ed8:	6818      	ldr	r0, [r3, #0]
  320eda:	2800      	cmp	r0, #0
  320edc:	d002      	beq.n	320ee4 <_ZN10EnvZoneMgrD1Ev+0x18>
  320ede:	6803      	ldr	r3, [r0, #0]
  320ee0:	685b      	ldr	r3, [r3, #4]
  320ee2:	4798      	blx	r3
  320ee4:	59a2      	ldr	r2, [r4, r6]
  320ee6:	2300      	movs	r3, #0
  320ee8:	6013      	str	r3, [r2, #0]
  320eea:	4a07      	ldr	r2, [pc, #28]	(320f08 <_ZN10EnvZoneMgrD1Ev+0x3c>)
  320eec:	58a2      	ldr	r2, [r4, r2]
  320eee:	6013      	str	r3, [r2, #0]
  320ef0:	6968      	ldr	r0, [r5, #20]
  320ef2:	2800      	cmp	r0, #0
  320ef4:	d002      	beq.n	320efc <_ZN10EnvZoneMgrD1Ev+0x30>
  320ef6:	2100      	movs	r1, #0
  320ef8:	f760 fa5e 	bl	2813b8 <_Z10CustomFreePvi>
  320efc:	1c28      	adds	r0, r5, #0
  320efe:	bd70      	pop	{r4, r5, r6, pc}
  320f00:	00352cb0 	.word	0x00352cb0
  320f04:	000018c0 	.word	0x000018c0
  320f08:	00001184 	.word	0x00001184
