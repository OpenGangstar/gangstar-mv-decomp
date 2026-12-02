/* _ZN5Menus6Dialog10SetMessageEi
 * Menus::Dialog::SetMessage(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48795
 * Address: 0x00358efd  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48795
 * Status: analysis listing
 */

00358efc <_ZN5Menus6Dialog10SetMessageEi>:
  358efc:	b510      	push	{r4, lr}
  358efe:	6803      	ldr	r3, [r0, #0]
  358f00:	1c0c      	adds	r4, r1, #0
  358f02:	6c5b      	ldr	r3, [r3, #68]
  358f04:	4798      	blx	r3
  358f06:	1c21      	adds	r1, r4, #0
  358f08:	f005 f8b0 	bl	35e06c <_ZN7Widgets6Dialog10SetMessageEi>
  358f0c:	bd10      	pop	{r4, pc}
