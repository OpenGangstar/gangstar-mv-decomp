/* _ZN11CWalkingHud9nearCoverEv
 * CWalkingHud::nearCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71585
 * Address: 0x002b7f91  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: CWalkingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71585
 * Status: analysis listing
 */

002b7f90 <_ZN11CWalkingHud9nearCoverEv>:
  2b7f90:	b570      	push	{r4, r5, r6, lr}
  2b7f92:	6803      	ldr	r3, [r0, #0]
  2b7f94:	4d13      	ldr	r5, [pc, #76]	(2b7fe4 <_ZN11CWalkingHud9nearCoverEv+0x54>)
  2b7f96:	1c04      	adds	r4, r0, #0
  2b7f98:	689b      	ldr	r3, [r3, #8]
  2b7f9a:	447d      	add	r5, pc
  2b7f9c:	4798      	blx	r3
  2b7f9e:	2800      	cmp	r0, #0
  2b7fa0:	d105      	bne.n	2b7fae <_ZN11CWalkingHud9nearCoverEv+0x1e>
  2b7fa2:	68a2      	ldr	r2, [r4, #8]
  2b7fa4:	2380      	movs	r3, #128
  2b7fa6:	009b      	lsls	r3, r3, #2
  2b7fa8:	4313      	orrs	r3, r2
  2b7faa:	60a3      	str	r3, [r4, #8]
  2b7fac:	bd70      	pop	{r4, r5, r6, pc}
  2b7fae:	4b0e      	ldr	r3, [pc, #56]	(2b7fe8 <_ZN11CWalkingHud9nearCoverEv+0x58>)
  2b7fb0:	58eb      	ldr	r3, [r5, r3]
  2b7fb2:	6818      	ldr	r0, [r3, #0]
  2b7fb4:	2388      	movs	r3, #136
  2b7fb6:	6802      	ldr	r2, [r0, #0]
  2b7fb8:	58d3      	ldr	r3, [r2, r3]
  2b7fba:	4798      	blx	r3
  2b7fbc:	2800      	cmp	r0, #0
  2b7fbe:	d10a      	bne.n	2b7fd6 <_ZN11CWalkingHud9nearCoverEv+0x46>
  2b7fc0:	6923      	ldr	r3, [r4, #16]
  2b7fc2:	21b9      	movs	r1, #185
  2b7fc4:	6ed8      	ldr	r0, [r3, #108]
  2b7fc6:	f007 fcbf 	bl	2bf948 <_ZN13VirtualButton8setFrameEi>
  2b7fca:	6923      	ldr	r3, [r4, #16]
  2b7fcc:	6ed8      	ldr	r0, [r3, #108]
  2b7fce:	6803      	ldr	r3, [r0, #0]
  2b7fd0:	691b      	ldr	r3, [r3, #16]
  2b7fd2:	4798      	blx	r3
  2b7fd4:	e7e5      	b.n	2b7fa2 <_ZN11CWalkingHud9nearCoverEv+0x12>
  2b7fd6:	6923      	ldr	r3, [r4, #16]
  2b7fd8:	21ba      	movs	r1, #186
  2b7fda:	6ed8      	ldr	r0, [r3, #108]
  2b7fdc:	f007 fcb4 	bl	2bf948 <_ZN13VirtualButton8setFrameEi>
  2b7fe0:	e7f3      	b.n	2b7fca <_ZN11CWalkingHud9nearCoverEv+0x3a>
  2b7fe2:	46c0      	nop			(mov r8, r8)
  2b7fe4:	003bbbea 	.word	0x003bbbea
  2b7fe8:	00002844 	.word	0x00002844
