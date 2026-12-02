/* _ZN6MenuFX14IsStateInStackEPNS_5StateE
 * MenuFX::IsStateInStack(MenuFX::State*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55214
 * Address: 0x003b0b6d  Size: 0x32
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55214
 * Status: analysis listing
 */

003b0b6c <_ZN6MenuFX14IsStateInStackEPNS_5StateE>:
  3b0b6c:	b510      	push	{r4, lr}
  3b0b6e:	238c      	movs	r3, #140
  3b0b70:	005b      	lsls	r3, r3, #1
  3b0b72:	58c4      	ldr	r4, [r0, r3]
  3b0b74:	2c00      	cmp	r4, #0
  3b0b76:	dd0e      	ble.n	3b0b96 <_ZN6MenuFX14IsStateInStackEPNS_5StateE+0x2a>
  3b0b78:	238a      	movs	r3, #138
  3b0b7a:	005b      	lsls	r3, r3, #1
  3b0b7c:	58c0      	ldr	r0, [r0, r3]
  3b0b7e:	2300      	movs	r3, #0
  3b0b80:	6802      	ldr	r2, [r0, #0]
  3b0b82:	428a      	cmp	r2, r1
  3b0b84:	d104      	bne.n	3b0b90 <_ZN6MenuFX14IsStateInStackEPNS_5StateE+0x24>
  3b0b86:	e008      	b.n	3b0b9a <_ZN6MenuFX14IsStateInStackEPNS_5StateE+0x2e>
  3b0b88:	009a      	lsls	r2, r3, #2
  3b0b8a:	5812      	ldr	r2, [r2, r0]
  3b0b8c:	428a      	cmp	r2, r1
  3b0b8e:	d004      	beq.n	3b0b9a <_ZN6MenuFX14IsStateInStackEPNS_5StateE+0x2e>
  3b0b90:	3301      	adds	r3, #1
  3b0b92:	42a3      	cmp	r3, r4
  3b0b94:	dbf8      	blt.n	3b0b88 <_ZN6MenuFX14IsStateInStackEPNS_5StateE+0x1c>
  3b0b96:	2000      	movs	r0, #0
  3b0b98:	bd10      	pop	{r4, pc}
  3b0b9a:	2001      	movs	r0, #1
  3b0b9c:	e7fc      	b.n	3b0b98 <_ZN6MenuFX14IsStateInStackEPNS_5StateE+0x2c>
