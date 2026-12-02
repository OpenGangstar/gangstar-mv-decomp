/* _ZN5Menus9CarRepairC1Ev
 * Menus::CarRepair::CarRepair()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64463
 * Address: 0x0035d05d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64463
 * Status: analysis listing
 */

0035d05c <_ZN5Menus9CarRepairC1Ev>:
  35d05c:	b570      	push	{r4, r5, r6, lr}
  35d05e:	4c06      	ldr	r4, [pc, #24]	(35d078 <_ZN5Menus9CarRepairC1Ev+0x1c>)
  35d060:	4906      	ldr	r1, [pc, #24]	(35d07c <_ZN5Menus9CarRepairC1Ev+0x20>)
  35d062:	1c05      	adds	r5, r0, #0
  35d064:	447c      	add	r4, pc
  35d066:	1861      	adds	r1, r4, r1
  35d068:	f7ff ff9c 	bl	35cfa4 <_ZN5Menus14ConfirmPaymentC2EPKc>
  35d06c:	4b04      	ldr	r3, [pc, #16]	(35d080 <_ZN5Menus9CarRepairC1Ev+0x24>)
  35d06e:	1c28      	adds	r0, r5, #0
  35d070:	58e3      	ldr	r3, [r4, r3]
  35d072:	3308      	adds	r3, #8
  35d074:	602b      	str	r3, [r5, #0]
  35d076:	bd70      	pop	{r4, r5, r6, pc}
  35d078:	00316b20 	.word	0x00316b20
  35d07c:	fff44cec 	.word	0xfff44cec
  35d080:	000027ac 	.word	0x000027ac
