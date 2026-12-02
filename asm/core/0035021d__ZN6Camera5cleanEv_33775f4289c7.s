/* _ZN6Camera5cleanEv
 * Camera::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61284
 * Address: 0x0035021d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera
 * Source file candidate: Camera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61284
 * Status: analysis listing
 */

0035021c <_ZN6Camera5cleanEv>:
  35021c:	b570      	push	{r4, r5, r6, lr}
  35021e:	4c08      	ldr	r4, [pc, #32]	(350240 <_ZN6Camera5cleanEv+0x24>)
  350220:	4e08      	ldr	r6, [pc, #32]	(350244 <_ZN6Camera5cleanEv+0x28>)
  350222:	447c      	add	r4, pc
  350224:	59a3      	ldr	r3, [r4, r6]
  350226:	681d      	ldr	r5, [r3, #0]
  350228:	2d00      	cmp	r5, #0
  35022a:	d005      	beq.n	350238 <_ZN6Camera5cleanEv+0x1c>
  35022c:	1c28      	adds	r0, r5, #0
  35022e:	f75c f865 	bl	2ac2fc <_ZN16PhysicAttributesD1Ev>
  350232:	1c28      	adds	r0, r5, #0
  350234:	f731 f8f6 	bl	281424 <_ZdlPv>
  350238:	59a3      	ldr	r3, [r4, r6]
  35023a:	2200      	movs	r2, #0
  35023c:	601a      	str	r2, [r3, #0]
  35023e:	bd70      	pop	{r4, r5, r6, pc}
  350240:	00323962 	.word	0x00323962
  350244:	00000a24 	.word	0x00000a24
