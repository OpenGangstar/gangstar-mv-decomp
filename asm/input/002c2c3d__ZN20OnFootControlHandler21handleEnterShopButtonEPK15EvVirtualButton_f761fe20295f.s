/* _ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton
 * OnFootControlHandler::handleEnterShopButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66709
 * Address: 0x002c2c3d  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: OnFootControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66709
 * Status: analysis listing
 */

002c2c3c <_ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton>:
  2c2c3c:	b510      	push	{r4, lr}
  2c2c3e:	4b0c      	ldr	r3, [pc, #48]	(2c2c70 <_ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton+0x34>)
  2c2c40:	688a      	ldr	r2, [r1, #8]
  2c2c42:	447b      	add	r3, pc
  2c2c44:	2a02      	cmp	r2, #2
  2c2c46:	d008      	beq.n	2c2c5a <_ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton+0x1e>
  2c2c48:	2a03      	cmp	r2, #3
  2c2c4a:	d005      	beq.n	2c2c58 <_ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton+0x1c>
  2c2c4c:	2a01      	cmp	r2, #1
  2c2c4e:	d003      	beq.n	2c2c58 <_ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton+0x1c>
  2c2c50:	6842      	ldr	r2, [r0, #4]
  2c2c52:	4b08      	ldr	r3, [pc, #32]	(2c2c74 <_ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton+0x38>)
  2c2c54:	2100      	movs	r1, #0
  2c2c56:	54d1      	strb	r1, [r2, r3]
  2c2c58:	bd10      	pop	{r4, pc}
  2c2c5a:	4a07      	ldr	r2, [pc, #28]	(2c2c78 <_ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton+0x3c>)
  2c2c5c:	589b      	ldr	r3, [r3, r2]
  2c2c5e:	681a      	ldr	r2, [r3, #0]
  2c2c60:	4b06      	ldr	r3, [pc, #24]	(2c2c7c <_ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton+0x40>)
  2c2c62:	58d0      	ldr	r0, [r2, r3]
  2c2c64:	2800      	cmp	r0, #0
  2c2c66:	d0f7      	beq.n	2c2c58 <_ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton+0x1c>
  2c2c68:	2101      	movs	r1, #1
  2c2c6a:	f068 febb 	bl	32b9e4 <_ZN4Shop7triggerEb>
  2c2c6e:	e7f3      	b.n	2c2c58 <_ZN20OnFootControlHandler21handleEnterShopButtonEPK15EvVirtualButton+0x1c>
  2c2c70:	003b0f42 	.word	0x003b0f42
  2c2c74:	00000666 	.word	0x00000666
  2c2c78:	00002844 	.word	0x00002844
  2c2c7c:	0000070c 	.word	0x0000070c
