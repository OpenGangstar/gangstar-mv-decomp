/* _ZN5Menus5InfosC1EPKc
 * Menus::Infos::Infos(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71761
 * Address: 0x0035d11d  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71761
 * Status: analysis listing
 */

0035d11c <_ZN5Menus5InfosC1EPKc>:
  35d11c:	b530      	push	{r4, r5, lr}
  35d11e:	b083      	sub	sp, #12
  35d120:	4d0c      	ldr	r5, [pc, #48]	(35d154 <_ZN5Menus5InfosC1EPKc+0x38>)
  35d122:	1c04      	adds	r4, r0, #0
  35d124:	f7ff ffde 	bl	35d0e4 <_ZN5Menus10InGameMenuC2EPKc>
  35d128:	4b0b      	ldr	r3, [pc, #44]	(35d158 <_ZN5Menus5InfosC1EPKc+0x3c>)
  35d12a:	447d      	add	r5, pc
  35d12c:	2200      	movs	r2, #0
  35d12e:	58eb      	ldr	r3, [r5, r3]
  35d130:	1c20      	adds	r0, r4, #0
  35d132:	4669      	mov	r1, sp
  35d134:	3308      	adds	r3, #8
  35d136:	6023      	str	r3, [r4, #0]
  35d138:	2370      	movs	r3, #112
  35d13a:	54e2      	strb	r2, [r4, r3]
  35d13c:	2311      	movs	r3, #17
  35d13e:	9300      	str	r3, [sp, #0]
  35d140:	305c      	adds	r0, #92
  35d142:	2313      	movs	r3, #19
  35d144:	2202      	movs	r2, #2
  35d146:	9301      	str	r3, [sp, #4]
  35d148:	f7ff fde0 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d14c:	b003      	add	sp, #12
  35d14e:	1c20      	adds	r0, r4, #0
  35d150:	bd30      	pop	{r4, r5, pc}
  35d152:	46c0      	nop			(mov r8, r8)
  35d154:	00316a5a 	.word	0x00316a5a
  35d158:	000004f0 	.word	0x000004f0
