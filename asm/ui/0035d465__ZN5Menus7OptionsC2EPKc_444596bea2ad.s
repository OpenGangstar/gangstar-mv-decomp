/* _ZN5Menus7OptionsC2EPKc
 * Menus::Options::Options(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50012
 * Address: 0x0035d465  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50012
 * Status: analysis listing
 */

0035d464 <_ZN5Menus7OptionsC2EPKc>:
  35d464:	b530      	push	{r4, r5, lr}
  35d466:	b083      	sub	sp, #12
  35d468:	4d0a      	ldr	r5, [pc, #40]	(35d494 <_ZN5Menus7OptionsC2EPKc+0x30>)
  35d46a:	1c04      	adds	r4, r0, #0
  35d46c:	f7ff fe3a 	bl	35d0e4 <_ZN5Menus10InGameMenuC2EPKc>
  35d470:	4b09      	ldr	r3, [pc, #36]	(35d498 <_ZN5Menus7OptionsC2EPKc+0x34>)
  35d472:	447d      	add	r5, pc
  35d474:	1c20      	adds	r0, r4, #0
  35d476:	58eb      	ldr	r3, [r5, r3]
  35d478:	4669      	mov	r1, sp
  35d47a:	305c      	adds	r0, #92
  35d47c:	3308      	adds	r3, #8
  35d47e:	6023      	str	r3, [r4, #0]
  35d480:	2311      	movs	r3, #17
  35d482:	9300      	str	r3, [sp, #0]
  35d484:	2202      	movs	r2, #2
  35d486:	2313      	movs	r3, #19
  35d488:	9301      	str	r3, [sp, #4]
  35d48a:	f7ff fc3f 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d48e:	b003      	add	sp, #12
  35d490:	1c20      	adds	r0, r4, #0
  35d492:	bd30      	pop	{r4, r5, pc}
  35d494:	00316712 	.word	0x00316712
  35d498:	00001a80 	.word	0x00001a80
