/* _ZN5Menus5InfosC2EPKc
 * Menus::Infos::Infos(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68862
 * Address: 0x0035d15d  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68862
 * Status: analysis listing
 */

0035d15c <_ZN5Menus5InfosC2EPKc>:
  35d15c:	b530      	push	{r4, r5, lr}
  35d15e:	b083      	sub	sp, #12
  35d160:	4d0c      	ldr	r5, [pc, #48]	(35d194 <_ZN5Menus5InfosC2EPKc+0x38>)
  35d162:	1c04      	adds	r4, r0, #0
  35d164:	f7ff ffbe 	bl	35d0e4 <_ZN5Menus10InGameMenuC2EPKc>
  35d168:	4b0b      	ldr	r3, [pc, #44]	(35d198 <_ZN5Menus5InfosC2EPKc+0x3c>)
  35d16a:	447d      	add	r5, pc
  35d16c:	2200      	movs	r2, #0
  35d16e:	58eb      	ldr	r3, [r5, r3]
  35d170:	1c20      	adds	r0, r4, #0
  35d172:	4669      	mov	r1, sp
  35d174:	3308      	adds	r3, #8
  35d176:	6023      	str	r3, [r4, #0]
  35d178:	2370      	movs	r3, #112
  35d17a:	54e2      	strb	r2, [r4, r3]
  35d17c:	2311      	movs	r3, #17
  35d17e:	9300      	str	r3, [sp, #0]
  35d180:	305c      	adds	r0, #92
  35d182:	2313      	movs	r3, #19
  35d184:	2202      	movs	r2, #2
  35d186:	9301      	str	r3, [sp, #4]
  35d188:	f7ff fdc0 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d18c:	b003      	add	sp, #12
  35d18e:	1c20      	adds	r0, r4, #0
  35d190:	bd30      	pop	{r4, r5, pc}
  35d192:	46c0      	nop			(mov r8, r8)
  35d194:	00316a1a 	.word	0x00316a1a
  35d198:	000004f0 	.word	0x000004f0
