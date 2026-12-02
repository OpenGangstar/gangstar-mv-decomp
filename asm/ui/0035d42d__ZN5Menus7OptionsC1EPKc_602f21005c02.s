/* _ZN5Menus7OptionsC1EPKc
 * Menus::Options::Options(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60916
 * Address: 0x0035d42d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60916
 * Status: analysis listing
 */

0035d42c <_ZN5Menus7OptionsC1EPKc>:
  35d42c:	b530      	push	{r4, r5, lr}
  35d42e:	b083      	sub	sp, #12
  35d430:	4d0a      	ldr	r5, [pc, #40]	(35d45c <_ZN5Menus7OptionsC1EPKc+0x30>)
  35d432:	1c04      	adds	r4, r0, #0
  35d434:	f7ff fe56 	bl	35d0e4 <_ZN5Menus10InGameMenuC2EPKc>
  35d438:	4b09      	ldr	r3, [pc, #36]	(35d460 <_ZN5Menus7OptionsC1EPKc+0x34>)
  35d43a:	447d      	add	r5, pc
  35d43c:	1c20      	adds	r0, r4, #0
  35d43e:	58eb      	ldr	r3, [r5, r3]
  35d440:	4669      	mov	r1, sp
  35d442:	305c      	adds	r0, #92
  35d444:	3308      	adds	r3, #8
  35d446:	6023      	str	r3, [r4, #0]
  35d448:	2311      	movs	r3, #17
  35d44a:	9300      	str	r3, [sp, #0]
  35d44c:	2202      	movs	r2, #2
  35d44e:	2313      	movs	r3, #19
  35d450:	9301      	str	r3, [sp, #4]
  35d452:	f7ff fc5b 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d456:	b003      	add	sp, #12
  35d458:	1c20      	adds	r0, r4, #0
  35d45a:	bd30      	pop	{r4, r5, pc}
  35d45c:	0031674a 	.word	0x0031674a
  35d460:	00001a80 	.word	0x00001a80
