/* _ZN5Menus17ServiceWeaponShopD0Ev
 * Menus::ServiceWeaponShop::~ServiceWeaponShop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70787
 * Address: 0x0035c8d1  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70787
 * Status: analysis listing
 */

0035c8d0 <_ZN5Menus17ServiceWeaponShopD0Ev>:
  35c8d0:	b510      	push	{r4, lr}
  35c8d2:	4b07      	ldr	r3, [pc, #28]	(35c8f0 <_ZN5Menus17ServiceWeaponShopD0Ev+0x20>)
  35c8d4:	4a07      	ldr	r2, [pc, #28]	(35c8f4 <_ZN5Menus17ServiceWeaponShopD0Ev+0x24>)
  35c8d6:	1c04      	adds	r4, r0, #0
  35c8d8:	447b      	add	r3, pc
  35c8da:	589a      	ldr	r2, [r3, r2]
  35c8dc:	3208      	adds	r2, #8
  35c8de:	6002      	str	r2, [r0, #0]
  35c8e0:	f7ff fc56 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c8e4:	1c20      	adds	r0, r4, #0
  35c8e6:	f724 fd9d 	bl	281424 <_ZdlPv>
  35c8ea:	1c20      	adds	r0, r4, #0
  35c8ec:	bd10      	pop	{r4, pc}
  35c8ee:	46c0      	nop			(mov r8, r8)
  35c8f0:	003172ac 	.word	0x003172ac
  35c8f4:	000032c4 	.word	0x000032c4
