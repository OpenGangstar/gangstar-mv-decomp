/* _ZN5Menus3Map7OnEventERN8RenderFX5EventE
 * Menus::Map::OnEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56260
 * Address: 0x0035c179  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56260
 * Status: analysis listing
 */

0035c178 <_ZN5Menus3Map7OnEventERN8RenderFX5EventE>:
  35c178:	b510      	push	{r4, lr}
  35c17a:	6f43      	ldr	r3, [r0, #116]
  35c17c:	2b00      	cmp	r3, #0
  35c17e:	dd03      	ble.n	35c188 <_ZN5Menus3Map7OnEventERN8RenderFX5EventE+0x10>
  35c180:	2201      	movs	r2, #1
  35c182:	2324      	movs	r3, #36
  35c184:	54ca      	strb	r2, [r1, r3]
  35c186:	bd10      	pop	{r4, pc}
  35c188:	f7ff ff80 	bl	35c08c <_ZN9MenuState7OnEventERN8RenderFX5EventE>
  35c18c:	e7fb      	b.n	35c186 <_ZN5Menus3Map7OnEventERN8RenderFX5EventE+0xe>
