/* _ZN4PoolD1Ev
 * Pool::~Pool()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65974
 * Address: 0x002b3cfd  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Pool; source-marker subsystem differs:world
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65974
 * Status: analysis listing
 */

002b3cfc <_ZN4PoolD1Ev>:
  2b3cfc:	b570      	push	{r4, r5, r6, lr}
  2b3cfe:	1c06      	adds	r6, r0, #0
  2b3d00:	6800      	ldr	r0, [r0, #0]
  2b3d02:	2800      	cmp	r0, #0
  2b3d04:	d001      	beq.n	2b3d0a <_ZN4PoolD1Ev+0xe>
  2b3d06:	f7cd fb87 	bl	281418 <_ZdaPv>
  2b3d0a:	2300      	movs	r3, #0
  2b3d0c:	6033      	str	r3, [r6, #0]
  2b3d0e:	69b4      	ldr	r4, [r6, #24]
  2b3d10:	69f3      	ldr	r3, [r6, #28]
  2b3d12:	1c18      	adds	r0, r3, #0
  2b3d14:	42a3      	cmp	r3, r4
  2b3d16:	d012      	beq.n	2b3d3e <_ZN4PoolD1Ev+0x42>
  2b3d18:	6825      	ldr	r5, [r4, #0]
  2b3d1a:	2d00      	cmp	r5, #0
  2b3d1c:	d006      	beq.n	2b3d2c <_ZN4PoolD1Ev+0x30>
  2b3d1e:	1c28      	adds	r0, r5, #0
  2b3d20:	f7ff fc2c 	bl	2b357c <_ZN4NodeD1Ev>
  2b3d24:	1c28      	adds	r0, r5, #0
  2b3d26:	f7cd fb7d 	bl	281424 <_ZdlPv>
  2b3d2a:	69f3      	ldr	r3, [r6, #28]
  2b3d2c:	3404      	adds	r4, #4
  2b3d2e:	1c18      	adds	r0, r3, #0
  2b3d30:	4284      	cmp	r4, r0
  2b3d32:	d1f1      	bne.n	2b3d18 <_ZN4PoolD1Ev+0x1c>
  2b3d34:	69b3      	ldr	r3, [r6, #24]
  2b3d36:	4298      	cmp	r0, r3
  2b3d38:	d001      	beq.n	2b3d3e <_ZN4PoolD1Ev+0x42>
  2b3d3a:	61f3      	str	r3, [r6, #28]
  2b3d3c:	1c18      	adds	r0, r3, #0
  2b3d3e:	2800      	cmp	r0, #0
  2b3d40:	d002      	beq.n	2b3d48 <_ZN4PoolD1Ev+0x4c>
  2b3d42:	2100      	movs	r1, #0
  2b3d44:	f7cd fb38 	bl	2813b8 <_Z10CustomFreePvi>
  2b3d48:	1c30      	adds	r0, r6, #0
  2b3d4a:	bd70      	pop	{r4, r5, r6, pc}
