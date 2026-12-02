/* _ZN5Menus6DialogC1EPKc
 * Menus::Dialog::Dialog(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51023
 * Address: 0x0035cc3d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51023
 * Status: analysis listing
 */

0035cc3c <_ZN5Menus6DialogC1EPKc>:
  35cc3c:	b570      	push	{r4, r5, r6, lr}
  35cc3e:	4c05      	ldr	r4, [pc, #20]	(35cc54 <_ZN5Menus6DialogC1EPKc+0x18>)
  35cc40:	1c05      	adds	r5, r0, #0
  35cc42:	f7ff ffe3 	bl	35cc0c <_ZN9MenuStateC2EPKc>
  35cc46:	4b04      	ldr	r3, [pc, #16]	(35cc58 <_ZN5Menus6DialogC1EPKc+0x1c>)
  35cc48:	447c      	add	r4, pc
  35cc4a:	1c28      	adds	r0, r5, #0
  35cc4c:	58e3      	ldr	r3, [r4, r3]
  35cc4e:	3308      	adds	r3, #8
  35cc50:	602b      	str	r3, [r5, #0]
  35cc52:	bd70      	pop	{r4, r5, r6, pc}
  35cc54:	00316f3c 	.word	0x00316f3c
  35cc58:	000020dc 	.word	0x000020dc
