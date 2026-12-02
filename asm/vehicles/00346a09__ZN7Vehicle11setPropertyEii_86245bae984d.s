/* _ZN7Vehicle11setPropertyEii
 * Vehicle::setProperty(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55737
 * Address: 0x00346a09  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55737
 * Status: analysis listing
 */

00346a08 <_ZN7Vehicle11setPropertyEii>:
  346a08:	b570      	push	{r4, r5, r6, lr}
  346a0a:	1c04      	adds	r4, r0, #0
  346a0c:	1c15      	adds	r5, r2, #0
  346a0e:	2946      	cmp	r1, #70
  346a10:	d002      	beq.n	346a18 <_ZN7Vehicle11setPropertyEii+0x10>
  346a12:	2990      	cmp	r1, #144
  346a14:	d009      	beq.n	346a2a <_ZN7Vehicle11setPropertyEii+0x22>
  346a16:	bd70      	pop	{r4, r5, r6, pc}
  346a18:	2a00      	cmp	r2, #0
  346a1a:	d112      	bne.n	346a42 <_ZN7Vehicle11setPropertyEii+0x3a>
  346a1c:	23c0      	movs	r3, #192
  346a1e:	005b      	lsls	r3, r3, #1
  346a20:	58c1      	ldr	r1, [r0, r3]
  346a22:	4a0c      	ldr	r2, [pc, #48]	(346a54 <_ZN7Vehicle11setPropertyEii+0x4c>)
  346a24:	400a      	ands	r2, r1
  346a26:	50c2      	str	r2, [r0, r3]
  346a28:	e7f5      	b.n	346a16 <_ZN7Vehicle11setPropertyEii+0xe>
  346a2a:	6802      	ldr	r2, [r0, #0]
  346a2c:	239a      	movs	r3, #154
  346a2e:	005b      	lsls	r3, r3, #1
  346a30:	58d3      	ldr	r3, [r2, r3]
  346a32:	4798      	blx	r3
  346a34:	2800      	cmp	r0, #0
  346a36:	d0ee      	beq.n	346a16 <_ZN7Vehicle11setPropertyEii+0xe>
  346a38:	1e6b      	subs	r3, r5, #1
  346a3a:	419d      	sbcs	r5, r3
  346a3c:	4b06      	ldr	r3, [pc, #24]	(346a58 <_ZN7Vehicle11setPropertyEii+0x50>)
  346a3e:	54e5      	strb	r5, [r4, r3]
  346a40:	e7e9      	b.n	346a16 <_ZN7Vehicle11setPropertyEii+0xe>
  346a42:	23c0      	movs	r3, #192
  346a44:	005b      	lsls	r3, r3, #1
  346a46:	58c1      	ldr	r1, [r0, r3]
  346a48:	2280      	movs	r2, #128
  346a4a:	0512      	lsls	r2, r2, #20
  346a4c:	430a      	orrs	r2, r1
  346a4e:	50c2      	str	r2, [r0, r3]
  346a50:	e7e1      	b.n	346a16 <_ZN7Vehicle11setPropertyEii+0xe>
  346a52:	46c0      	nop			(mov r8, r8)
  346a54:	f7ffffff 	.word	0xf7ffffff
  346a58:	000003fa 	.word	0x000003fa
