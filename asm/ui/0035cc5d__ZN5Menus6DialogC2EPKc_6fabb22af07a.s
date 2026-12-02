/* _ZN5Menus6DialogC2EPKc
 * Menus::Dialog::Dialog(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69020
 * Address: 0x0035cc5d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69020
 * Status: analysis listing
 */

0035cc5c <_ZN5Menus6DialogC2EPKc>:
  35cc5c:	b570      	push	{r4, r5, r6, lr}
  35cc5e:	4c05      	ldr	r4, [pc, #20]	(35cc74 <_ZN5Menus6DialogC2EPKc+0x18>)
  35cc60:	1c05      	adds	r5, r0, #0
  35cc62:	f7ff ffd3 	bl	35cc0c <_ZN9MenuStateC2EPKc>
  35cc66:	4b04      	ldr	r3, [pc, #16]	(35cc78 <_ZN5Menus6DialogC2EPKc+0x1c>)
  35cc68:	447c      	add	r4, pc
  35cc6a:	1c28      	adds	r0, r5, #0
  35cc6c:	58e3      	ldr	r3, [r4, r3]
  35cc6e:	3308      	adds	r3, #8
  35cc70:	602b      	str	r3, [r5, #0]
  35cc72:	bd70      	pop	{r4, r5, r6, pc}
  35cc74:	00316f1c 	.word	0x00316f1c
  35cc78:	000020dc 	.word	0x000020dc
