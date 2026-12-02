/* _ZN5Trail7CleanUpEv
 * Trail::CleanUp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65665
 * Address: 0x002e1d35  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail
 * Source file candidate: Trail.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65665
 * Status: analysis listing
 */

002e1d34 <_ZN5Trail7CleanUpEv>:
  2e1d34:	b510      	push	{r4, lr}
  2e1d36:	1c04      	adds	r4, r0, #0
  2e1d38:	f7a0 fb66 	bl	282408 <_ZN11Application11GetInstanceEv>
  2e1d3c:	6d60      	ldr	r0, [r4, #84]
  2e1d3e:	2800      	cmp	r0, #0
  2e1d40:	d00b      	beq.n	2e1d5a <_ZN5Trail7CleanUpEv+0x26>
  2e1d42:	6803      	ldr	r3, [r0, #0]
  2e1d44:	6e9b      	ldr	r3, [r3, #104]
  2e1d46:	4798      	blx	r3
  2e1d48:	6d63      	ldr	r3, [r4, #84]
  2e1d4a:	681a      	ldr	r2, [r3, #0]
  2e1d4c:	3a0c      	subs	r2, #12
  2e1d4e:	6810      	ldr	r0, [r2, #0]
  2e1d50:	1818      	adds	r0, r3, r0
  2e1d52:	f7a0 f9cb 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e1d56:	2300      	movs	r3, #0
  2e1d58:	6563      	str	r3, [r4, #84]
  2e1d5a:	6d20      	ldr	r0, [r4, #80]
  2e1d5c:	2800      	cmp	r0, #0
  2e1d5e:	d003      	beq.n	2e1d68 <_ZN5Trail7CleanUpEv+0x34>
  2e1d60:	2300      	movs	r3, #0
  2e1d62:	6523      	str	r3, [r4, #80]
  2e1d64:	f7a0 f9c2 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e1d68:	2396      	movs	r3, #150
  2e1d6a:	009b      	lsls	r3, r3, #2
  2e1d6c:	6063      	str	r3, [r4, #4]
  2e1d6e:	1c20      	adds	r0, r4, #0
  2e1d70:	490a      	ldr	r1, [pc, #40]	(2e1d9c <_ZN5Trail7CleanUpEv+0x68>)
  2e1d72:	f7ff ff37 	bl	2e1be4 <_ZN5Trail15SetSegmentWidthEf>
  2e1d76:	6a60      	ldr	r0, [r4, #36]
  2e1d78:	2300      	movs	r3, #0
  2e1d7a:	6123      	str	r3, [r4, #16]
  2e1d7c:	6163      	str	r3, [r4, #20]
  2e1d7e:	61a3      	str	r3, [r4, #24]
  2e1d80:	61e3      	str	r3, [r4, #28]
  2e1d82:	6223      	str	r3, [r4, #32]
  2e1d84:	62a3      	str	r3, [r4, #40]
  2e1d86:	62e3      	str	r3, [r4, #44]
  2e1d88:	2800      	cmp	r0, #0
  2e1d8a:	d001      	beq.n	2e1d90 <_ZN5Trail7CleanUpEv+0x5c>
  2e1d8c:	f79f fb44 	bl	281418 <_ZdaPv>
  2e1d90:	2300      	movs	r3, #0
  2e1d92:	2244      	movs	r2, #68
  2e1d94:	6263      	str	r3, [r4, #36]
  2e1d96:	54a3      	strb	r3, [r4, r2]
  2e1d98:	bd10      	pop	{r4, pc}
  2e1d9a:	46c0      	nop			(mov r8, r8)
  2e1d9c:	41c80000 	.word	0x41c80000
