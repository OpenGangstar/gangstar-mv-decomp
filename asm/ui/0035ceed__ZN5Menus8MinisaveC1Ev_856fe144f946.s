/* _ZN5Menus8MinisaveC1Ev
 * Menus::Minisave::Minisave()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56394
 * Address: 0x0035ceed  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56394
 * Status: analysis listing
 */

0035ceec <_ZN5Menus8MinisaveC1Ev>:
  35ceec:	b570      	push	{r4, r5, r6, lr}
  35ceee:	4c06      	ldr	r4, [pc, #24]	(35cf08 <_ZN5Menus8MinisaveC1Ev+0x1c>)
  35cef0:	4906      	ldr	r1, [pc, #24]	(35cf0c <_ZN5Menus8MinisaveC1Ev+0x20>)
  35cef2:	1c05      	adds	r5, r0, #0
  35cef4:	447c      	add	r4, pc
  35cef6:	1861      	adds	r1, r4, r1
  35cef8:	f7ff ffd8 	bl	35ceac <_ZN5Menus7ConfirmC2EPKc>
  35cefc:	4b04      	ldr	r3, [pc, #16]	(35cf10 <_ZN5Menus8MinisaveC1Ev+0x24>)
  35cefe:	1c28      	adds	r0, r5, #0
  35cf00:	58e3      	ldr	r3, [r4, r3]
  35cf02:	3308      	adds	r3, #8
  35cf04:	602b      	str	r3, [r5, #0]
  35cf06:	bd70      	pop	{r4, r5, r6, pc}
  35cf08:	00316c90 	.word	0x00316c90
  35cf0c:	fff452a4 	.word	0xfff452a4
  35cf10:	00001154 	.word	0x00001154
