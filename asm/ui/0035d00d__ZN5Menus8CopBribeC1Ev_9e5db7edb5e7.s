/* _ZN5Menus8CopBribeC1Ev
 * Menus::CopBribe::CopBribe()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66426
 * Address: 0x0035d00d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66426
 * Status: analysis listing
 */

0035d00c <_ZN5Menus8CopBribeC1Ev>:
  35d00c:	b570      	push	{r4, r5, r6, lr}
  35d00e:	4c06      	ldr	r4, [pc, #24]	(35d028 <_ZN5Menus8CopBribeC1Ev+0x1c>)
  35d010:	4906      	ldr	r1, [pc, #24]	(35d02c <_ZN5Menus8CopBribeC1Ev+0x20>)
  35d012:	1c05      	adds	r5, r0, #0
  35d014:	447c      	add	r4, pc
  35d016:	1861      	adds	r1, r4, r1
  35d018:	f7ff ffc4 	bl	35cfa4 <_ZN5Menus14ConfirmPaymentC2EPKc>
  35d01c:	4b04      	ldr	r3, [pc, #16]	(35d030 <_ZN5Menus8CopBribeC1Ev+0x24>)
  35d01e:	1c28      	adds	r0, r5, #0
  35d020:	58e3      	ldr	r3, [r4, r3]
  35d022:	3308      	adds	r3, #8
  35d024:	602b      	str	r3, [r5, #0]
  35d026:	bd70      	pop	{r4, r5, r6, pc}
  35d028:	00316b70 	.word	0x00316b70
  35d02c:	fff44be0 	.word	0xfff44be0
  35d030:	000035f0 	.word	0x000035f0
