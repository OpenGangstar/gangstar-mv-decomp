/* _ZN7DayTime6deinitEv
 * DayTime::deinit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61924
 * Address: 0x0031fa71  Size: 0x88
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61924
 * Status: analysis listing
 */

0031fa70 <_ZN7DayTime6deinitEv>:
  31fa70:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  31fa72:	4d1b      	ldr	r5, [pc, #108]	(31fae0 <_ZN7DayTime6deinitEv+0x70>)
  31fa74:	4b1b      	ldr	r3, [pc, #108]	(31fae4 <_ZN7DayTime6deinitEv+0x74>)
  31fa76:	2700      	movs	r7, #0
  31fa78:	447d      	add	r5, pc
  31fa7a:	58ec      	ldr	r4, [r5, r3]
  31fa7c:	1c26      	adds	r6, r4, #0
  31fa7e:	3610      	adds	r6, #16
  31fa80:	6820      	ldr	r0, [r4, #0]
  31fa82:	2800      	cmp	r0, #0
  31fa84:	d002      	beq.n	31fa8c <_ZN7DayTime6deinitEv+0x1c>
  31fa86:	6803      	ldr	r3, [r0, #0]
  31fa88:	685b      	ldr	r3, [r3, #4]
  31fa8a:	4798      	blx	r3
  31fa8c:	c480      	stmia	r4!, {r7}
  31fa8e:	42b4      	cmp	r4, r6
  31fa90:	d1f6      	bne.n	31fa80 <_ZN7DayTime6deinitEv+0x10>
  31fa92:	4c15      	ldr	r4, [pc, #84]	(31fae8 <_ZN7DayTime6deinitEv+0x78>)
  31fa94:	592b      	ldr	r3, [r5, r4]
  31fa96:	6818      	ldr	r0, [r3, #0]
  31fa98:	2800      	cmp	r0, #0
  31fa9a:	d002      	beq.n	31faa2 <_ZN7DayTime6deinitEv+0x32>
  31fa9c:	6803      	ldr	r3, [r0, #0]
  31fa9e:	685b      	ldr	r3, [r3, #4]
  31faa0:	4798      	blx	r3
  31faa2:	592b      	ldr	r3, [r5, r4]
  31faa4:	4c11      	ldr	r4, [pc, #68]	(31faec <_ZN7DayTime6deinitEv+0x7c>)
  31faa6:	2200      	movs	r2, #0
  31faa8:	601a      	str	r2, [r3, #0]
  31faaa:	592b      	ldr	r3, [r5, r4]
  31faac:	6818      	ldr	r0, [r3, #0]
  31faae:	2800      	cmp	r0, #0
  31fab0:	d002      	beq.n	31fab8 <_ZN7DayTime6deinitEv+0x48>
  31fab2:	6803      	ldr	r3, [r0, #0]
  31fab4:	685b      	ldr	r3, [r3, #4]
  31fab6:	4798      	blx	r3
  31fab8:	592b      	ldr	r3, [r5, r4]
  31faba:	4c0d      	ldr	r4, [pc, #52]	(31faf0 <_ZN7DayTime6deinitEv+0x80>)
  31fabc:	2200      	movs	r2, #0
  31fabe:	601a      	str	r2, [r3, #0]
  31fac0:	592b      	ldr	r3, [r5, r4]
  31fac2:	6818      	ldr	r0, [r3, #0]
  31fac4:	2800      	cmp	r0, #0
  31fac6:	d002      	beq.n	31face <_ZN7DayTime6deinitEv+0x5e>
  31fac8:	6803      	ldr	r3, [r0, #0]
  31faca:	685b      	ldr	r3, [r3, #4]
  31facc:	4798      	blx	r3
  31face:	592b      	ldr	r3, [r5, r4]
  31fad0:	2200      	movs	r2, #0
  31fad2:	601a      	str	r2, [r3, #0]
  31fad4:	4b07      	ldr	r3, [pc, #28]	(31faf4 <_ZN7DayTime6deinitEv+0x84>)
  31fad6:	58e9      	ldr	r1, [r5, r3]
  31fad8:	2388      	movs	r3, #136
  31fada:	005b      	lsls	r3, r3, #1
  31fadc:	50ca      	str	r2, [r1, r3]
  31fade:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  31fae0:	0035410c 	.word	0x0035410c
  31fae4:	000033b4 	.word	0x000033b4
  31fae8:	000016f0 	.word	0x000016f0
  31faec:	000026e0 	.word	0x000026e0
  31faf0:	000033d0 	.word	0x000033d0
  31faf4:	000005c4 	.word	0x000005c4
