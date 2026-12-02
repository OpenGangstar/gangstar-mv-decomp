/* _ZN5Menus7Confirm6NotifyEPK10MenuWidgeti
 * Menus::Confirm::Notify(MenuWidget const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69766
 * Address: 0x00358e85  Size: 0x76
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69766
 * Status: analysis listing
 */

00358e84 <_ZN5Menus7Confirm6NotifyEPK10MenuWidgeti>:
  358e84:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  358e86:	1c04      	adds	r4, r0, #0
  358e88:	1c0d      	adds	r5, r1, #0
  358e8a:	1c16      	adds	r6, r2, #0
  358e8c:	f7ff fe3e 	bl	358b0c <_ZN9MenuState6NotifyEPK10MenuWidgeti>
  358e90:	f7fd f824 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  358e94:	6823      	ldr	r3, [r4, #0]
  358e96:	1c07      	adds	r7, r0, #0
  358e98:	1c20      	adds	r0, r4, #0
  358e9a:	6c5b      	ldr	r3, [r3, #68]
  358e9c:	4798      	blx	r3
  358e9e:	4285      	cmp	r5, r0
  358ea0:	d001      	beq.n	358ea6 <_ZN5Menus7Confirm6NotifyEPK10MenuWidgeti+0x22>
  358ea2:	2000      	movs	r0, #0
  358ea4:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  358ea6:	2e01      	cmp	r6, #1
  358ea8:	d007      	beq.n	358eba <_ZN5Menus7Confirm6NotifyEPK10MenuWidgeti+0x36>
  358eaa:	2375      	movs	r3, #117
  358eac:	5ce2      	ldrb	r2, [r4, r3]
  358eae:	2a00      	cmp	r2, #0
  358eb0:	d0f7      	beq.n	358ea2 <_ZN5Menus7Confirm6NotifyEPK10MenuWidgeti+0x1e>
  358eb2:	2200      	movs	r2, #0
  358eb4:	54e2      	strb	r2, [r4, r3]
  358eb6:	2000      	movs	r0, #0
  358eb8:	e7f4      	b.n	358ea4 <_ZN5Menus7Confirm6NotifyEPK10MenuWidgeti+0x20>
  358eba:	1c28      	adds	r0, r5, #0
  358ebc:	f005 f8d8 	bl	35e070 <_ZNK7Widgets6Dialog16GetPressedButtonEv>
  358ec0:	1c03      	adds	r3, r0, #0
  358ec2:	3b0b      	subs	r3, #11
  358ec4:	425a      	negs	r2, r3
  358ec6:	4153      	adcs	r3, r2
  358ec8:	2274      	movs	r2, #116
  358eca:	54a3      	strb	r3, [r4, r2]
  358ecc:	2575      	movs	r5, #117
  358ece:	5d62      	ldrb	r2, [r4, r5]
  358ed0:	2a00      	cmp	r2, #0
  358ed2:	d004      	beq.n	358ede <_ZN5Menus7Confirm6NotifyEPK10MenuWidgeti+0x5a>
  358ed4:	2b00      	cmp	r3, #0
  358ed6:	d108      	bne.n	358eea <_ZN5Menus7Confirm6NotifyEPK10MenuWidgeti+0x66>
  358ed8:	2200      	movs	r2, #0
  358eda:	2375      	movs	r3, #117
  358edc:	54e2      	strb	r2, [r4, r3]
  358ede:	1c38      	adds	r0, r7, #0
  358ee0:	2101      	movs	r1, #1
  358ee2:	f7fc fa25 	bl	355330 <_ZN11MenuManager3popEb>
  358ee6:	2001      	movs	r0, #1
  358ee8:	e7dc      	b.n	358ea4 <_ZN5Menus7Confirm6NotifyEPK10MenuWidgeti+0x20>
  358eea:	f729 fa8d 	bl	282408 <_ZN11Application11GetInstanceEv>
  358eee:	f72c fd77 	bl	2859e0 <_ZN11Application15ExitApplicationEv>
  358ef2:	5d63      	ldrb	r3, [r4, r5]
  358ef4:	2b00      	cmp	r3, #0
  358ef6:	d1ef      	bne.n	358ed8 <_ZN5Menus7Confirm6NotifyEPK10MenuWidgeti+0x54>
  358ef8:	e7f1      	b.n	358ede <_ZN5Menus7Confirm6NotifyEPK10MenuWidgeti+0x5a>
