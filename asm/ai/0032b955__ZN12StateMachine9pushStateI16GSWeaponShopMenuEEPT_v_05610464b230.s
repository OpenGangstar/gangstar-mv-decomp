/* _ZN12StateMachine9pushStateI16GSWeaponShopMenuEEPT_v
 * GSWeaponShopMenu* StateMachine::pushState<GSWeaponShopMenu>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63361
 * Address: 0x0032b955  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine; source-marker subsystem differs:ui
 * Source file candidate: Shop.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63361
 * Status: analysis listing
 */

0032b954 <_ZN12StateMachine9pushStateI16GSWeaponShopMenuEEPT_v>:
  32b954:	b570      	push	{r4, r5, r6, lr}
  32b956:	4b09      	ldr	r3, [pc, #36]	(32b97c <_ZN12StateMachine9pushStateI16GSWeaponShopMenuEEPT_v+0x28>)
  32b958:	4909      	ldr	r1, [pc, #36]	(32b980 <_ZN12StateMachine9pushStateI16GSWeaponShopMenuEEPT_v+0x2c>)
  32b95a:	1c05      	adds	r5, r0, #0
  32b95c:	447b      	add	r3, pc
  32b95e:	1859      	adds	r1, r3, r1
  32b960:	225d      	movs	r2, #93
  32b962:	2004      	movs	r0, #4
  32b964:	2301      	movs	r3, #1
  32b966:	f755 fddb 	bl	281520 <_Z11CustomAllocjPKcii>
  32b96a:	1c04      	adds	r4, r0, #0
  32b96c:	f770 fdd0 	bl	29c510 <_ZN16GSWeaponShopMenuC1Ev>
  32b970:	1c28      	adds	r0, r5, #0
  32b972:	1c21      	adds	r1, r4, #0
  32b974:	f762 fd6c 	bl	28e450 <_ZN12StateMachine10_pushStateEP9StateBase>
  32b978:	1c20      	adds	r0, r4, #0
  32b97a:	bd70      	pop	{r4, r5, r6, pc}
  32b97c:	00348228 	.word	0x00348228
  32b980:	fff43b54 	.word	0xfff43b54
