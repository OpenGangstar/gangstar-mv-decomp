/* _ZN5Menus16BlockingTutorialC2Ev
 * Menus::BlockingTutorial::BlockingTutorial()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67220
 * Address: 0x0035df85  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67220
 * Status: analysis listing
 */

0035df84 <_ZN5Menus16BlockingTutorialC2Ev>:
  35df84:	b530      	push	{r4, r5, lr}
  35df86:	4d16      	ldr	r5, [pc, #88]	(35dfe0 <_ZN5Menus16BlockingTutorialC2Ev+0x5c>)
  35df88:	4916      	ldr	r1, [pc, #88]	(35dfe4 <_ZN5Menus16BlockingTutorialC2Ev+0x60>)
  35df8a:	b083      	sub	sp, #12
  35df8c:	447d      	add	r5, pc
  35df8e:	1869      	adds	r1, r5, r1
  35df90:	1c04      	adds	r4, r0, #0
  35df92:	f7ff ffa9 	bl	35dee8 <_ZN5Menus8TutorialC2EPKc>
  35df96:	4b14      	ldr	r3, [pc, #80]	(35dfe8 <_ZN5Menus16BlockingTutorialC2Ev+0x64>)
  35df98:	6e20      	ldr	r0, [r4, #96]
  35df9a:	58eb      	ldr	r3, [r5, r3]
  35df9c:	1c25      	adds	r5, r4, #0
  35df9e:	355c      	adds	r5, #92
  35dfa0:	3308      	adds	r3, #8
  35dfa2:	6023      	str	r3, [r4, #0]
  35dfa4:	2800      	cmp	r0, #0
  35dfa6:	dd0d      	ble.n	35dfc4 <_ZN5Menus16BlockingTutorialC2Ev+0x40>
  35dfa8:	6de3      	ldr	r3, [r4, #92]
  35dfaa:	2100      	movs	r1, #0
  35dfac:	681a      	ldr	r2, [r3, #0]
  35dfae:	2a17      	cmp	r2, #23
  35dfb0:	d012      	beq.n	35dfd8 <_ZN5Menus16BlockingTutorialC2Ev+0x54>
  35dfb2:	3304      	adds	r3, #4
  35dfb4:	2100      	movs	r1, #0
  35dfb6:	e002      	b.n	35dfbe <_ZN5Menus16BlockingTutorialC2Ev+0x3a>
  35dfb8:	cb04      	ldmia	r3!, {r2}
  35dfba:	2a17      	cmp	r2, #23
  35dfbc:	d00c      	beq.n	35dfd8 <_ZN5Menus16BlockingTutorialC2Ev+0x54>
  35dfbe:	3101      	adds	r1, #1
  35dfc0:	4281      	cmp	r1, r0
  35dfc2:	dbf9      	blt.n	35dfb8 <_ZN5Menus16BlockingTutorialC2Ev+0x34>
  35dfc4:	1c28      	adds	r0, r5, #0
  35dfc6:	2318      	movs	r3, #24
  35dfc8:	a901      	add	r1, sp, #4
  35dfca:	2201      	movs	r2, #1
  35dfcc:	9301      	str	r3, [sp, #4]
  35dfce:	f7fe fe9d 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35dfd2:	b003      	add	sp, #12
  35dfd4:	1c20      	adds	r0, r4, #0
  35dfd6:	bd30      	pop	{r4, r5, pc}
  35dfd8:	1c28      	adds	r0, r5, #0
  35dfda:	f7fa ff3b 	bl	358e54 <_ZN7gameswf5arrayIiE6removeEi>
  35dfde:	e7f1      	b.n	35dfc4 <_ZN5Menus16BlockingTutorialC2Ev+0x40>
  35dfe0:	00315bf8 	.word	0x00315bf8
  35dfe4:	fff44bcc 	.word	0xfff44bcc
  35dfe8:	000021f4 	.word	0x000021f4
