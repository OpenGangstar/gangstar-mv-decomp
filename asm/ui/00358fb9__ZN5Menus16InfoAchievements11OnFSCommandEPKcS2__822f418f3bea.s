/* _ZN5Menus16InfoAchievements11OnFSCommandEPKcS2_
 * Menus::InfoAchievements::OnFSCommand(char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62472
 * Address: 0x00358fb9  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62472
 * Status: analysis listing
 */

00358fb8 <_ZN5Menus16InfoAchievements11OnFSCommandEPKcS2_>:
  358fb8:	b570      	push	{r4, r5, r6, lr}
  358fba:	4b14      	ldr	r3, [pc, #80]	(35900c <_ZN5Menus16InfoAchievements11OnFSCommandEPKcS2_+0x54>)
  358fbc:	4a14      	ldr	r2, [pc, #80]	(359010 <_ZN5Menus16InfoAchievements11OnFSCommandEPKcS2_+0x58>)
  358fbe:	1c04      	adds	r4, r0, #0
  358fc0:	447b      	add	r3, pc
  358fc2:	189b      	adds	r3, r3, r2
  358fc4:	1c08      	adds	r0, r1, #0
  358fc6:	1c19      	adds	r1, r3, #0
  358fc8:	f725 ec48 	blx	27e85c <_stack+0x1fe85c>
  358fcc:	2800      	cmp	r0, #0
  358fce:	d000      	beq.n	358fd2 <_ZN5Menus16InfoAchievements11OnFSCommandEPKcS2_+0x1a>
  358fd0:	bd70      	pop	{r4, r5, r6, pc}
  358fd2:	f7fc ff83 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  358fd6:	23f6      	movs	r3, #246
  358fd8:	005b      	lsls	r3, r3, #1
  358fda:	58c2      	ldr	r2, [r0, r3]
  358fdc:	2300      	movs	r3, #0
  358fde:	2a0b      	cmp	r2, #11
  358fe0:	dc07      	bgt.n	358ff2 <_ZN5Menus16InfoAchievements11OnFSCommandEPKcS2_+0x3a>
  358fe2:	2571      	movs	r5, #113
  358fe4:	1c18      	adds	r0, r3, #0
  358fe6:	5d61      	ldrb	r1, [r4, r5]
  358fe8:	f005 f8f8 	bl	35e1dc <_ZN7Widgets12Achievements6UpdateEb>
  358fec:	2300      	movs	r3, #0
  358fee:	5563      	strb	r3, [r4, r5]
  358ff0:	e7ee      	b.n	358fd0 <_ZN5Menus16InfoAchievements11OnFSCommandEPKcS2_+0x18>
  358ff2:	23f4      	movs	r3, #244
  358ff4:	005b      	lsls	r3, r3, #1
  358ff6:	58c3      	ldr	r3, [r0, r3]
  358ff8:	2571      	movs	r5, #113
  358ffa:	5d61      	ldrb	r1, [r4, r5]
  358ffc:	6adb      	ldr	r3, [r3, #44]
  358ffe:	1c18      	adds	r0, r3, #0
  359000:	f005 f8ec 	bl	35e1dc <_ZN7Widgets12Achievements6UpdateEb>
  359004:	2300      	movs	r3, #0
  359006:	5563      	strb	r3, [r4, r5]
  359008:	e7e2      	b.n	358fd0 <_ZN5Menus16InfoAchievements11OnFSCommandEPKcS2_+0x18>
  35900a:	46c0      	nop			(mov r8, r8)
  35900c:	0031abc4 	.word	0x0031abc4
  359010:	fff4fd8c 	.word	0xfff4fd8c
