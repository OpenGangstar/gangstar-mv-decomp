/* _ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton
 * OnFootControlHandler::handleMiniMapButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69943
 * Address: 0x002c2ca1  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: OnFootControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69943
 * Status: analysis listing
 */

002c2ca0 <_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton>:
  2c2ca0:	b510      	push	{r4, lr}
  2c2ca2:	688b      	ldr	r3, [r1, #8]
  2c2ca4:	1c04      	adds	r4, r0, #0
  2c2ca6:	2b02      	cmp	r3, #2
  2c2ca8:	d000      	beq.n	2c2cac <_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0xc>
  2c2caa:	bd10      	pop	{r4, pc}
  2c2cac:	6840      	ldr	r0, [r0, #4]
  2c2cae:	4b10      	ldr	r3, [pc, #64]	(2c2cf0 <_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x50>)
  2c2cb0:	5cc3      	ldrb	r3, [r0, r3]
  2c2cb2:	2b00      	cmp	r3, #0
  2c2cb4:	d103      	bne.n	2c2cbe <_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x1e>
  2c2cb6:	4b0f      	ldr	r3, [pc, #60]	(2c2cf4 <_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x54>)
  2c2cb8:	5cc3      	ldrb	r3, [r0, r3]
  2c2cba:	2b00      	cmp	r3, #0
  2c2cbc:	d012      	beq.n	2c2ce4 <_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x44>
  2c2cbe:	2101      	movs	r1, #1
  2c2cc0:	f054 fb68 	bl	317394 <_ZN9Character11lowerWeaponEb>
  2c2cc4:	f7c2 f96a 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c2cc8:	2100      	movs	r1, #0
  2c2cca:	f0ac ff1f 	bl	36fb0c <_ZN12SoundManager13stopAllSoundsEi>
  2c2cce:	2002      	movs	r0, #2
  2c2cd0:	f7bb ed3a 	blx	27e748 <_stack+0x1fe748>
  2c2cd4:	2000      	movs	r0, #0
  2c2cd6:	f7d7 fc3b 	bl	29a550 <_ZN12GSInGameMenu12switchFadeinEb>
  2c2cda:	f7c2 f97d 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  2c2cde:	f7c3 ff37 	bl	286b50 <_ZN12StateMachine9pushStateI12GSInGameMenuEEPT_v>
  2c2ce2:	e7e2      	b.n	2c2caa <_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0xa>
  2c2ce4:	6802      	ldr	r2, [r0, #0]
  2c2ce6:	23a4      	movs	r3, #164
  2c2ce8:	58d3      	ldr	r3, [r2, r3]
  2c2cea:	4798      	blx	r3
  2c2cec:	6860      	ldr	r0, [r4, #4]
  2c2cee:	e7e6      	b.n	2c2cbe <_ZN20OnFootControlHandler19handleMiniMapButtonEPK15EvVirtualButton+0x1e>
  2c2cf0:	00000455 	.word	0x00000455
  2c2cf4:	00000456 	.word	0x00000456
