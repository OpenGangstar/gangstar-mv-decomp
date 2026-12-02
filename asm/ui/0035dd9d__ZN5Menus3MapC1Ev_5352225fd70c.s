/* _ZN5Menus3MapC1Ev
 * Menus::Map::Map()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60319
 * Address: 0x0035dd9d  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60319
 * Status: analysis listing
 */

0035dd9c <_ZN5Menus3MapC1Ev>:
  35dd9c:	b530      	push	{r4, r5, lr}
  35dd9e:	4d0f      	ldr	r5, [pc, #60]	(35dddc <_ZN5Menus3MapC1Ev+0x40>)
  35dda0:	490f      	ldr	r1, [pc, #60]	(35dde0 <_ZN5Menus3MapC1Ev+0x44>)
  35dda2:	b083      	sub	sp, #12
  35dda4:	447d      	add	r5, pc
  35dda6:	1869      	adds	r1, r5, r1
  35dda8:	1c04      	adds	r4, r0, #0
  35ddaa:	f7ff f99b 	bl	35d0e4 <_ZN5Menus10InGameMenuC2EPKc>
  35ddae:	4b0d      	ldr	r3, [pc, #52]	(35dde4 <_ZN5Menus3MapC1Ev+0x48>)
  35ddb0:	2270      	movs	r2, #112
  35ddb2:	1c20      	adds	r0, r4, #0
  35ddb4:	58eb      	ldr	r3, [r5, r3]
  35ddb6:	4669      	mov	r1, sp
  35ddb8:	305c      	adds	r0, #92
  35ddba:	3308      	adds	r3, #8
  35ddbc:	6023      	str	r3, [r4, #0]
  35ddbe:	2300      	movs	r3, #0
  35ddc0:	54a3      	strb	r3, [r4, r2]
  35ddc2:	2271      	movs	r2, #113
  35ddc4:	54a3      	strb	r3, [r4, r2]
  35ddc6:	6763      	str	r3, [r4, #116]
  35ddc8:	2302      	movs	r3, #2
  35ddca:	9300      	str	r3, [sp, #0]
  35ddcc:	2202      	movs	r2, #2
  35ddce:	2304      	movs	r3, #4
  35ddd0:	9301      	str	r3, [sp, #4]
  35ddd2:	f7fe ff9b 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35ddd6:	b003      	add	sp, #12
  35ddd8:	1c20      	adds	r0, r4, #0
  35ddda:	bd30      	pop	{r4, r5, pc}
  35dddc:	00315de0 	.word	0x00315de0
  35dde0:	fff43c94 	.word	0xfff43c94
  35dde4:	00002044 	.word	0x00002044
