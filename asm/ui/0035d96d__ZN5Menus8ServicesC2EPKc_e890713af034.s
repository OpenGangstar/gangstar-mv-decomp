/* _ZN5Menus8ServicesC2EPKc
 * Menus::Services::Services(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65433
 * Address: 0x0035d96d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65433
 * Status: analysis listing
 */

0035d96c <_ZN5Menus8ServicesC2EPKc>:
  35d96c:	b530      	push	{r4, r5, lr}
  35d96e:	b083      	sub	sp, #12
  35d970:	4d0a      	ldr	r5, [pc, #40]	(35d99c <_ZN5Menus8ServicesC2EPKc+0x30>)
  35d972:	1c04      	adds	r4, r0, #0
  35d974:	f7ff fbb6 	bl	35d0e4 <_ZN5Menus10InGameMenuC2EPKc>
  35d978:	4b09      	ldr	r3, [pc, #36]	(35d9a0 <_ZN5Menus8ServicesC2EPKc+0x34>)
  35d97a:	447d      	add	r5, pc
  35d97c:	1c20      	adds	r0, r4, #0
  35d97e:	58eb      	ldr	r3, [r5, r3]
  35d980:	4669      	mov	r1, sp
  35d982:	305c      	adds	r0, #92
  35d984:	3308      	adds	r3, #8
  35d986:	6023      	str	r3, [r4, #0]
  35d988:	2311      	movs	r3, #17
  35d98a:	9300      	str	r3, [sp, #0]
  35d98c:	2202      	movs	r2, #2
  35d98e:	2313      	movs	r3, #19
  35d990:	9301      	str	r3, [sp, #4]
  35d992:	f7ff f9bb 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d996:	b003      	add	sp, #12
  35d998:	1c20      	adds	r0, r4, #0
  35d99a:	bd30      	pop	{r4, r5, pc}
  35d99c:	0031620a 	.word	0x0031620a
  35d9a0:	00002198 	.word	0x00002198
