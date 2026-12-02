/* _ZN5Menus9CarRepairC2Ev
 * Menus::CarRepair::CarRepair()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60427
 * Address: 0x0035d085  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60427
 * Status: analysis listing
 */

0035d084 <_ZN5Menus9CarRepairC2Ev>:
  35d084:	b570      	push	{r4, r5, r6, lr}
  35d086:	4c06      	ldr	r4, [pc, #24]	(35d0a0 <_ZN5Menus9CarRepairC2Ev+0x1c>)
  35d088:	4906      	ldr	r1, [pc, #24]	(35d0a4 <_ZN5Menus9CarRepairC2Ev+0x20>)
  35d08a:	1c05      	adds	r5, r0, #0
  35d08c:	447c      	add	r4, pc
  35d08e:	1861      	adds	r1, r4, r1
  35d090:	f7ff ff88 	bl	35cfa4 <_ZN5Menus14ConfirmPaymentC2EPKc>
  35d094:	4b04      	ldr	r3, [pc, #16]	(35d0a8 <_ZN5Menus9CarRepairC2Ev+0x24>)
  35d096:	1c28      	adds	r0, r5, #0
  35d098:	58e3      	ldr	r3, [r4, r3]
  35d09a:	3308      	adds	r3, #8
  35d09c:	602b      	str	r3, [r5, #0]
  35d09e:	bd70      	pop	{r4, r5, r6, pc}
  35d0a0:	00316af8 	.word	0x00316af8
  35d0a4:	fff44cec 	.word	0xfff44cec
  35d0a8:	000027ac 	.word	0x000027ac
