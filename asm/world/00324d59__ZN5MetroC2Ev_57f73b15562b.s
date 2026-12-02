/* _ZN5MetroC2Ev
 * Metro::Metro()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70734
 * Address: 0x00324d59  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Metro
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70734
 * Status: analysis listing
 */

00324d58 <_ZN5MetroC2Ev>:
  324d58:	b570      	push	{r4, r5, r6, lr}
  324d5a:	4d0e      	ldr	r5, [pc, #56]	(324d94 <_ZN5MetroC2Ev+0x3c>)
  324d5c:	1c04      	adds	r4, r0, #0
  324d5e:	f77a fc59 	bl	29f614 <_ZN11LevelObjectC2Ev>
  324d62:	4b0d      	ldr	r3, [pc, #52]	(324d98 <_ZN5MetroC2Ev+0x40>)
  324d64:	447d      	add	r5, pc
  324d66:	1c20      	adds	r0, r4, #0
  324d68:	58eb      	ldr	r3, [r5, r3]
  324d6a:	3308      	adds	r3, #8
  324d6c:	6023      	str	r3, [r4, #0]
  324d6e:	2300      	movs	r3, #0
  324d70:	62e3      	str	r3, [r4, #44]
  324d72:	2300      	movs	r3, #0
  324d74:	6423      	str	r3, [r4, #64]
  324d76:	6463      	str	r3, [r4, #68]
  324d78:	64a3      	str	r3, [r4, #72]
  324d7a:	64e3      	str	r3, [r4, #76]
  324d7c:	6523      	str	r3, [r4, #80]
  324d7e:	6563      	str	r3, [r4, #84]
  324d80:	65a3      	str	r3, [r4, #88]
  324d82:	65e3      	str	r3, [r4, #92]
  324d84:	6623      	str	r3, [r4, #96]
  324d86:	6663      	str	r3, [r4, #100]
  324d88:	66a3      	str	r3, [r4, #104]
  324d8a:	2301      	movs	r3, #1
  324d8c:	425b      	negs	r3, r3
  324d8e:	66e3      	str	r3, [r4, #108]
  324d90:	bd70      	pop	{r4, r5, r6, pc}
  324d92:	46c0      	nop			(mov r8, r8)
  324d94:	0034ee20 	.word	0x0034ee20
  324d98:	000009bc 	.word	0x000009bc
