/* _ZN5Menus8MinisaveC2Ev
 * Menus::Minisave::Minisave()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58975
 * Address: 0x0035cf15  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58975
 * Status: analysis listing
 */

0035cf14 <_ZN5Menus8MinisaveC2Ev>:
  35cf14:	b570      	push	{r4, r5, r6, lr}
  35cf16:	4c06      	ldr	r4, [pc, #24]	(35cf30 <_ZN5Menus8MinisaveC2Ev+0x1c>)
  35cf18:	4906      	ldr	r1, [pc, #24]	(35cf34 <_ZN5Menus8MinisaveC2Ev+0x20>)
  35cf1a:	1c05      	adds	r5, r0, #0
  35cf1c:	447c      	add	r4, pc
  35cf1e:	1861      	adds	r1, r4, r1
  35cf20:	f7ff ffc4 	bl	35ceac <_ZN5Menus7ConfirmC2EPKc>
  35cf24:	4b04      	ldr	r3, [pc, #16]	(35cf38 <_ZN5Menus8MinisaveC2Ev+0x24>)
  35cf26:	1c28      	adds	r0, r5, #0
  35cf28:	58e3      	ldr	r3, [r4, r3]
  35cf2a:	3308      	adds	r3, #8
  35cf2c:	602b      	str	r3, [r5, #0]
  35cf2e:	bd70      	pop	{r4, r5, r6, pc}
  35cf30:	00316c68 	.word	0x00316c68
  35cf34:	fff452a4 	.word	0xfff452a4
  35cf38:	00001154 	.word	0x00001154
