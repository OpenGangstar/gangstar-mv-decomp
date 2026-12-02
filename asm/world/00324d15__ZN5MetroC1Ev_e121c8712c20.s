/* _ZN5MetroC1Ev
 * Metro::Metro()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66387
 * Address: 0x00324d15  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Metro
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66387
 * Status: analysis listing
 */

00324d14 <_ZN5MetroC1Ev>:
  324d14:	b570      	push	{r4, r5, r6, lr}
  324d16:	4d0e      	ldr	r5, [pc, #56]	(324d50 <_ZN5MetroC1Ev+0x3c>)
  324d18:	1c04      	adds	r4, r0, #0
  324d1a:	f77a fc7b 	bl	29f614 <_ZN11LevelObjectC2Ev>
  324d1e:	4b0d      	ldr	r3, [pc, #52]	(324d54 <_ZN5MetroC1Ev+0x40>)
  324d20:	447d      	add	r5, pc
  324d22:	1c20      	adds	r0, r4, #0
  324d24:	58eb      	ldr	r3, [r5, r3]
  324d26:	3308      	adds	r3, #8
  324d28:	6023      	str	r3, [r4, #0]
  324d2a:	2300      	movs	r3, #0
  324d2c:	62e3      	str	r3, [r4, #44]
  324d2e:	2300      	movs	r3, #0
  324d30:	6423      	str	r3, [r4, #64]
  324d32:	6463      	str	r3, [r4, #68]
  324d34:	64a3      	str	r3, [r4, #72]
  324d36:	64e3      	str	r3, [r4, #76]
  324d38:	6523      	str	r3, [r4, #80]
  324d3a:	6563      	str	r3, [r4, #84]
  324d3c:	65a3      	str	r3, [r4, #88]
  324d3e:	65e3      	str	r3, [r4, #92]
  324d40:	6623      	str	r3, [r4, #96]
  324d42:	6663      	str	r3, [r4, #100]
  324d44:	66a3      	str	r3, [r4, #104]
  324d46:	2301      	movs	r3, #1
  324d48:	425b      	negs	r3, r3
  324d4a:	66e3      	str	r3, [r4, #108]
  324d4c:	bd70      	pop	{r4, r5, r6, pc}
  324d4e:	46c0      	nop			(mov r8, r8)
  324d50:	0034ee64 	.word	0x0034ee64
  324d54:	000009bc 	.word	0x000009bc
