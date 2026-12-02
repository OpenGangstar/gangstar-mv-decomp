/* _ZN5Gauge12triggerFlashEii
 * Gauge::triggerFlash(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67537
 * Address: 0x002b9f8d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Gauge
 * Source file candidate: Gauge.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67537
 * Status: analysis listing
 */

002b9f8c <_ZN5Gauge12triggerFlashEii>:
  2b9f8c:	b510      	push	{r4, lr}
  2b9f8e:	2380      	movs	r3, #128
  2b9f90:	50c2      	str	r2, [r0, r3]
  2b9f92:	67c1      	str	r1, [r0, #124]
  2b9f94:	1e4b      	subs	r3, r1, #1
  2b9f96:	4199      	sbcs	r1, r3
  2b9f98:	2379      	movs	r3, #121
  2b9f9a:	54c1      	strb	r1, [r0, r3]
  2b9f9c:	1c04      	adds	r4, r0, #0
  2b9f9e:	f7c8 fa33 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b9fa2:	4b04      	ldr	r3, [pc, #16]	(2b9fb4 <_ZN5Gauge12triggerFlashEii+0x28>)
  2b9fa4:	58c3      	ldr	r3, [r0, r3]
  2b9fa6:	6a18      	ldr	r0, [r3, #32]
  2b9fa8:	6803      	ldr	r3, [r0, #0]
  2b9faa:	691b      	ldr	r3, [r3, #16]
  2b9fac:	4798      	blx	r3
  2b9fae:	2384      	movs	r3, #132
  2b9fb0:	50e0      	str	r0, [r4, r3]
  2b9fb2:	bd10      	pop	{r4, pc}
  2b9fb4:	000179bc 	.word	0x000179bc
