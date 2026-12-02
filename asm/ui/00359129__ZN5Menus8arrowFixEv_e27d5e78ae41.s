/* _ZN5Menus8arrowFixEv
 * Menus::arrowFix()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58326
 * Address: 0x00359129  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58326
 * Status: analysis listing
 */

00359128 <_ZN5Menus8arrowFixEv>:
  359128:	b570      	push	{r4, r5, r6, lr}
  35912a:	f7fc fed7 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35912e:	4c0a      	ldr	r4, [pc, #40]	(359158 <_ZN5Menus8arrowFixEv+0x30>)
  359130:	490a      	ldr	r1, [pc, #40]	(35915c <_ZN5Menus8arrowFixEv+0x34>)
  359132:	2200      	movs	r2, #0
  359134:	447c      	add	r4, pc
  359136:	1861      	adds	r1, r4, r1
  359138:	1c05      	adds	r5, r0, #0
  35913a:	f7fc fef9 	bl	355f30 <_ZN11MenuManager8switchToEPKcb>
  35913e:	4908      	ldr	r1, [pc, #32]	(359160 <_ZN5Menus8arrowFixEv+0x38>)
  359140:	1c28      	adds	r0, r5, #0
  359142:	2200      	movs	r2, #0
  359144:	1861      	adds	r1, r4, r1
  359146:	f7fc fef3 	bl	355f30 <_ZN11MenuManager8switchToEPKcb>
  35914a:	4906      	ldr	r1, [pc, #24]	(359164 <_ZN5Menus8arrowFixEv+0x3c>)
  35914c:	1c28      	adds	r0, r5, #0
  35914e:	2200      	movs	r2, #0
  359150:	1861      	adds	r1, r4, r1
  359152:	f7fc feed 	bl	355f30 <_ZN11MenuManager8switchToEPKcb>
  359156:	bd70      	pop	{r4, r5, r6, pc}
  359158:	0031aa50 	.word	0x0031aa50
  35915c:	fff4f88c 	.word	0xfff4f88c
  359160:	fff4f8a0 	.word	0xfff4f8a0
  359164:	fff4fdac 	.word	0xfff4fdac
