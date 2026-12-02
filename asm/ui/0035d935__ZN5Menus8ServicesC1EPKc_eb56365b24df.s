/* _ZN5Menus8ServicesC1EPKc
 * Menus::Services::Services(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58937
 * Address: 0x0035d935  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58937
 * Status: analysis listing
 */

0035d934 <_ZN5Menus8ServicesC1EPKc>:
  35d934:	b530      	push	{r4, r5, lr}
  35d936:	b083      	sub	sp, #12
  35d938:	4d0a      	ldr	r5, [pc, #40]	(35d964 <_ZN5Menus8ServicesC1EPKc+0x30>)
  35d93a:	1c04      	adds	r4, r0, #0
  35d93c:	f7ff fbd2 	bl	35d0e4 <_ZN5Menus10InGameMenuC2EPKc>
  35d940:	4b09      	ldr	r3, [pc, #36]	(35d968 <_ZN5Menus8ServicesC1EPKc+0x34>)
  35d942:	447d      	add	r5, pc
  35d944:	1c20      	adds	r0, r4, #0
  35d946:	58eb      	ldr	r3, [r5, r3]
  35d948:	4669      	mov	r1, sp
  35d94a:	305c      	adds	r0, #92
  35d94c:	3308      	adds	r3, #8
  35d94e:	6023      	str	r3, [r4, #0]
  35d950:	2311      	movs	r3, #17
  35d952:	9300      	str	r3, [sp, #0]
  35d954:	2202      	movs	r2, #2
  35d956:	2313      	movs	r3, #19
  35d958:	9301      	str	r3, [sp, #4]
  35d95a:	f7ff f9d7 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d95e:	b003      	add	sp, #12
  35d960:	1c20      	adds	r0, r4, #0
  35d962:	bd30      	pop	{r4, r5, pc}
  35d964:	00316242 	.word	0x00316242
  35d968:	00002198 	.word	0x00002198
