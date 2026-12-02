/* _ZN5Menus14ConfirmPayment8SetPriceEi
 * Menus::ConfirmPayment::SetPrice(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48697
 * Address: 0x00358e2d  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48697
 * Status: analysis listing
 */

00358e2c <_ZN5Menus14ConfirmPayment8SetPriceEi>:
  358e2c:	b510      	push	{r4, lr}
  358e2e:	1c0c      	adds	r4, r1, #0
  358e30:	f7fd f854 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  358e34:	23f6      	movs	r3, #246
  358e36:	005b      	lsls	r3, r3, #1
  358e38:	58c2      	ldr	r2, [r0, r3]
  358e3a:	2300      	movs	r3, #0
  358e3c:	2a1e      	cmp	r2, #30
  358e3e:	dd03      	ble.n	358e48 <_ZN5Menus14ConfirmPayment8SetPriceEi+0x1c>
  358e40:	23f4      	movs	r3, #244
  358e42:	005b      	lsls	r3, r3, #1
  358e44:	58c3      	ldr	r3, [r0, r3]
  358e46:	6f9b      	ldr	r3, [r3, #120]
  358e48:	1c18      	adds	r0, r3, #0
  358e4a:	1c21      	adds	r1, r4, #0
  358e4c:	f005 f90c 	bl	35e068 <_ZN7Widgets14ConfirmPayment8SetPriceEi>
  358e50:	bd10      	pop	{r4, pc}
