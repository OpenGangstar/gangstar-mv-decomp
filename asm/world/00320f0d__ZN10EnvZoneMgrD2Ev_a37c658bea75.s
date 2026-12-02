/* _ZN10EnvZoneMgrD2Ev
 * EnvZoneMgr::~EnvZoneMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59240
 * Address: 0x00320f0d  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneMgr
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59240
 * Status: analysis listing
 */

00320f0c <_ZN10EnvZoneMgrD2Ev>:
  320f0c:	b570      	push	{r4, r5, r6, lr}
  320f0e:	4c0c      	ldr	r4, [pc, #48]	(320f40 <_ZN10EnvZoneMgrD2Ev+0x34>)
  320f10:	4e0c      	ldr	r6, [pc, #48]	(320f44 <_ZN10EnvZoneMgrD2Ev+0x38>)
  320f12:	1c05      	adds	r5, r0, #0
  320f14:	447c      	add	r4, pc
  320f16:	59a3      	ldr	r3, [r4, r6]
  320f18:	6818      	ldr	r0, [r3, #0]
  320f1a:	2800      	cmp	r0, #0
  320f1c:	d002      	beq.n	320f24 <_ZN10EnvZoneMgrD2Ev+0x18>
  320f1e:	6803      	ldr	r3, [r0, #0]
  320f20:	685b      	ldr	r3, [r3, #4]
  320f22:	4798      	blx	r3
  320f24:	59a2      	ldr	r2, [r4, r6]
  320f26:	2300      	movs	r3, #0
  320f28:	6013      	str	r3, [r2, #0]
  320f2a:	4a07      	ldr	r2, [pc, #28]	(320f48 <_ZN10EnvZoneMgrD2Ev+0x3c>)
  320f2c:	58a2      	ldr	r2, [r4, r2]
  320f2e:	6013      	str	r3, [r2, #0]
  320f30:	6968      	ldr	r0, [r5, #20]
  320f32:	2800      	cmp	r0, #0
  320f34:	d002      	beq.n	320f3c <_ZN10EnvZoneMgrD2Ev+0x30>
  320f36:	2100      	movs	r1, #0
  320f38:	f760 fa3e 	bl	2813b8 <_Z10CustomFreePvi>
  320f3c:	1c28      	adds	r0, r5, #0
  320f3e:	bd70      	pop	{r4, r5, r6, pc}
  320f40:	00352c70 	.word	0x00352c70
  320f44:	000018c0 	.word	0x000018c0
  320f48:	00001184 	.word	0x00001184
