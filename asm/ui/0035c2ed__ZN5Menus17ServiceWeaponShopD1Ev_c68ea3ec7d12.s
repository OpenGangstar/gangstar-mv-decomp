/* _ZN5Menus17ServiceWeaponShopD1Ev
 * Menus::ServiceWeaponShop::~ServiceWeaponShop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62856
 * Address: 0x0035c2ed  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62856
 * Status: analysis listing
 */

0035c2ec <_ZN5Menus17ServiceWeaponShopD1Ev>:
  35c2ec:	b510      	push	{r4, lr}
  35c2ee:	4b05      	ldr	r3, [pc, #20]	(35c304 <_ZN5Menus17ServiceWeaponShopD1Ev+0x18>)
  35c2f0:	4a05      	ldr	r2, [pc, #20]	(35c308 <_ZN5Menus17ServiceWeaponShopD1Ev+0x1c>)
  35c2f2:	1c04      	adds	r4, r0, #0
  35c2f4:	447b      	add	r3, pc
  35c2f6:	589a      	ldr	r2, [r3, r2]
  35c2f8:	3208      	adds	r2, #8
  35c2fa:	6002      	str	r2, [r0, #0]
  35c2fc:	f7ff ff48 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c300:	1c20      	adds	r0, r4, #0
  35c302:	bd10      	pop	{r4, pc}
  35c304:	00317890 	.word	0x00317890
  35c308:	000032c4 	.word	0x000032c4
