/* _ZN5Menus16BlockingTutorialC1Ev
 * Menus::BlockingTutorial::BlockingTutorial()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71457
 * Address: 0x0035df1d  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71457
 * Status: analysis listing
 */

0035df1c <_ZN5Menus16BlockingTutorialC1Ev>:
  35df1c:	b530      	push	{r4, r5, lr}
  35df1e:	4d16      	ldr	r5, [pc, #88]	(35df78 <_ZN5Menus16BlockingTutorialC1Ev+0x5c>)
  35df20:	4916      	ldr	r1, [pc, #88]	(35df7c <_ZN5Menus16BlockingTutorialC1Ev+0x60>)
  35df22:	b083      	sub	sp, #12
  35df24:	447d      	add	r5, pc
  35df26:	1869      	adds	r1, r5, r1
  35df28:	1c04      	adds	r4, r0, #0
  35df2a:	f7ff ffdd 	bl	35dee8 <_ZN5Menus8TutorialC2EPKc>
  35df2e:	4b14      	ldr	r3, [pc, #80]	(35df80 <_ZN5Menus16BlockingTutorialC1Ev+0x64>)
  35df30:	6e20      	ldr	r0, [r4, #96]
  35df32:	58eb      	ldr	r3, [r5, r3]
  35df34:	1c25      	adds	r5, r4, #0
  35df36:	355c      	adds	r5, #92
  35df38:	3308      	adds	r3, #8
  35df3a:	6023      	str	r3, [r4, #0]
  35df3c:	2800      	cmp	r0, #0
  35df3e:	dd0d      	ble.n	35df5c <_ZN5Menus16BlockingTutorialC1Ev+0x40>
  35df40:	6de3      	ldr	r3, [r4, #92]
  35df42:	2100      	movs	r1, #0
  35df44:	681a      	ldr	r2, [r3, #0]
  35df46:	2a17      	cmp	r2, #23
  35df48:	d012      	beq.n	35df70 <_ZN5Menus16BlockingTutorialC1Ev+0x54>
  35df4a:	3304      	adds	r3, #4
  35df4c:	2100      	movs	r1, #0
  35df4e:	e002      	b.n	35df56 <_ZN5Menus16BlockingTutorialC1Ev+0x3a>
  35df50:	cb04      	ldmia	r3!, {r2}
  35df52:	2a17      	cmp	r2, #23
  35df54:	d00c      	beq.n	35df70 <_ZN5Menus16BlockingTutorialC1Ev+0x54>
  35df56:	3101      	adds	r1, #1
  35df58:	4281      	cmp	r1, r0
  35df5a:	dbf9      	blt.n	35df50 <_ZN5Menus16BlockingTutorialC1Ev+0x34>
  35df5c:	1c28      	adds	r0, r5, #0
  35df5e:	2318      	movs	r3, #24
  35df60:	a901      	add	r1, sp, #4
  35df62:	2201      	movs	r2, #1
  35df64:	9301      	str	r3, [sp, #4]
  35df66:	f7fe fed1 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35df6a:	b003      	add	sp, #12
  35df6c:	1c20      	adds	r0, r4, #0
  35df6e:	bd30      	pop	{r4, r5, pc}
  35df70:	1c28      	adds	r0, r5, #0
  35df72:	f7fa ff6f 	bl	358e54 <_ZN7gameswf5arrayIiE6removeEi>
  35df76:	e7f1      	b.n	35df5c <_ZN5Menus16BlockingTutorialC1Ev+0x40>
  35df78:	00315c60 	.word	0x00315c60
  35df7c:	fff44bcc 	.word	0xfff44bcc
  35df80:	000021f4 	.word	0x000021f4
