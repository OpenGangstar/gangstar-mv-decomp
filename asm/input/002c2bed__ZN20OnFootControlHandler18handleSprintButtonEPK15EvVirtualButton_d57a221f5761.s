/* _ZN20OnFootControlHandler18handleSprintButtonEPK15EvVirtualButton
 * OnFootControlHandler::handleSprintButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70296
 * Address: 0x002c2bed  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: OnFootControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70296
 * Status: analysis listing
 */

002c2bec <_ZN20OnFootControlHandler18handleSprintButtonEPK15EvVirtualButton>:
  2c2bec:	688b      	ldr	r3, [r1, #8]
  2c2bee:	3b02      	subs	r3, #2
  2c2bf0:	2b01      	cmp	r3, #1
  2c2bf2:	d904      	bls.n	2c2bfe <_ZN20OnFootControlHandler18handleSprintButtonEPK15EvVirtualButton+0x12>
  2c2bf4:	6842      	ldr	r2, [r0, #4]
  2c2bf6:	4b04      	ldr	r3, [pc, #16]	(2c2c08 <_ZN20OnFootControlHandler18handleSprintButtonEPK15EvVirtualButton+0x1c>)
  2c2bf8:	2101      	movs	r1, #1
  2c2bfa:	54d1      	strb	r1, [r2, r3]
  2c2bfc:	4770      	bx	lr
  2c2bfe:	6842      	ldr	r2, [r0, #4]
  2c2c00:	4b01      	ldr	r3, [pc, #4]	(2c2c08 <_ZN20OnFootControlHandler18handleSprintButtonEPK15EvVirtualButton+0x1c>)
  2c2c02:	2100      	movs	r1, #0
  2c2c04:	54d1      	strb	r1, [r2, r3]
  2c2c06:	e7f9      	b.n	2c2bfc <_ZN20OnFootControlHandler18handleSprintButtonEPK15EvVirtualButton+0x10>
  2c2c08:	00000666 	.word	0x00000666
