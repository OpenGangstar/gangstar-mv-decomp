/* _ZN5Menus16InGameWeaponShopD0Ev
 * Menus::InGameWeaponShop::~InGameWeaponShop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57364
 * Address: 0x0035cb01  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57364
 * Status: analysis listing
 */

0035cb00 <_ZN5Menus16InGameWeaponShopD0Ev>:
  35cb00:	b510      	push	{r4, lr}
  35cb02:	4b07      	ldr	r3, [pc, #28]	(35cb20 <_ZN5Menus16InGameWeaponShopD0Ev+0x20>)
  35cb04:	4a07      	ldr	r2, [pc, #28]	(35cb24 <_ZN5Menus16InGameWeaponShopD0Ev+0x24>)
  35cb06:	1c04      	adds	r4, r0, #0
  35cb08:	447b      	add	r3, pc
  35cb0a:	589a      	ldr	r2, [r3, r2]
  35cb0c:	3208      	adds	r2, #8
  35cb0e:	6002      	str	r2, [r0, #0]
  35cb10:	f7ff fb3e 	bl	35c190 <_ZN9MenuStateD2Ev>
  35cb14:	1c20      	adds	r0, r4, #0
  35cb16:	f724 fc85 	bl	281424 <_ZdlPv>
  35cb1a:	1c20      	adds	r0, r4, #0
  35cb1c:	bd10      	pop	{r4, pc}
  35cb1e:	46c0      	nop			(mov r8, r8)
  35cb20:	0031707c 	.word	0x0031707c
  35cb24:	000032c4 	.word	0x000032c4
