/* _ZN5Menus3MapC2Ev
 * Menus::Map::Map()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53913
 * Address: 0x0035dde9  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53913
 * Status: analysis listing
 */

0035dde8 <_ZN5Menus3MapC2Ev>:
  35dde8:	b530      	push	{r4, r5, lr}
  35ddea:	4d0f      	ldr	r5, [pc, #60]	(35de28 <_ZN5Menus3MapC2Ev+0x40>)
  35ddec:	490f      	ldr	r1, [pc, #60]	(35de2c <_ZN5Menus3MapC2Ev+0x44>)
  35ddee:	b083      	sub	sp, #12
  35ddf0:	447d      	add	r5, pc
  35ddf2:	1869      	adds	r1, r5, r1
  35ddf4:	1c04      	adds	r4, r0, #0
  35ddf6:	f7ff f975 	bl	35d0e4 <_ZN5Menus10InGameMenuC2EPKc>
  35ddfa:	4b0d      	ldr	r3, [pc, #52]	(35de30 <_ZN5Menus3MapC2Ev+0x48>)
  35ddfc:	2270      	movs	r2, #112
  35ddfe:	1c20      	adds	r0, r4, #0
  35de00:	58eb      	ldr	r3, [r5, r3]
  35de02:	4669      	mov	r1, sp
  35de04:	305c      	adds	r0, #92
  35de06:	3308      	adds	r3, #8
  35de08:	6023      	str	r3, [r4, #0]
  35de0a:	2300      	movs	r3, #0
  35de0c:	54a3      	strb	r3, [r4, r2]
  35de0e:	2271      	movs	r2, #113
  35de10:	54a3      	strb	r3, [r4, r2]
  35de12:	6763      	str	r3, [r4, #116]
  35de14:	2302      	movs	r3, #2
  35de16:	9300      	str	r3, [sp, #0]
  35de18:	2202      	movs	r2, #2
  35de1a:	2304      	movs	r3, #4
  35de1c:	9301      	str	r3, [sp, #4]
  35de1e:	f7fe ff75 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35de22:	b003      	add	sp, #12
  35de24:	1c20      	adds	r0, r4, #0
  35de26:	bd30      	pop	{r4, r5, pc}
  35de28:	00315d94 	.word	0x00315d94
  35de2c:	fff43c94 	.word	0xfff43c94
  35de30:	00002044 	.word	0x00002044
