/* _ZN5Menus16InGameWeaponShopD1Ev
 * Menus::InGameWeaponShop::~InGameWeaponShop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62066
 * Address: 0x0035c30d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62066
 * Status: analysis listing
 */

0035c30c <_ZN5Menus16InGameWeaponShopD1Ev>:
  35c30c:	b510      	push	{r4, lr}
  35c30e:	4b05      	ldr	r3, [pc, #20]	(35c324 <_ZN5Menus16InGameWeaponShopD1Ev+0x18>)
  35c310:	4a05      	ldr	r2, [pc, #20]	(35c328 <_ZN5Menus16InGameWeaponShopD1Ev+0x1c>)
  35c312:	1c04      	adds	r4, r0, #0
  35c314:	447b      	add	r3, pc
  35c316:	589a      	ldr	r2, [r3, r2]
  35c318:	3208      	adds	r2, #8
  35c31a:	6002      	str	r2, [r0, #0]
  35c31c:	f7ff ff38 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c320:	1c20      	adds	r0, r4, #0
  35c322:	bd10      	pop	{r4, pc}
  35c324:	00317870 	.word	0x00317870
  35c328:	000032c4 	.word	0x000032c4
