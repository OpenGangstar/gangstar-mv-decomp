/* _ZN5Menus8TutorialC2EPKc
 * Menus::Tutorial::Tutorial(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64138
 * Address: 0x0035dee9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64138
 * Status: analysis listing
 */

0035dee8 <_ZN5Menus8TutorialC2EPKc>:
  35dee8:	b530      	push	{r4, r5, lr}
  35deea:	b083      	sub	sp, #12
  35deec:	4d09      	ldr	r5, [pc, #36]	(35df14 <_ZN5Menus8TutorialC2EPKc+0x2c>)
  35deee:	1c04      	adds	r4, r0, #0
  35def0:	f7fe fe8c 	bl	35cc0c <_ZN9MenuStateC2EPKc>
  35def4:	4b08      	ldr	r3, [pc, #32]	(35df18 <_ZN5Menus8TutorialC2EPKc+0x30>)
  35def6:	447d      	add	r5, pc
  35def8:	1c20      	adds	r0, r4, #0
  35defa:	58eb      	ldr	r3, [r5, r3]
  35defc:	a901      	add	r1, sp, #4
  35defe:	305c      	adds	r0, #92
  35df00:	3308      	adds	r3, #8
  35df02:	6023      	str	r3, [r4, #0]
  35df04:	2201      	movs	r2, #1
  35df06:	2317      	movs	r3, #23
  35df08:	9301      	str	r3, [sp, #4]
  35df0a:	f7fe feff 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35df0e:	b003      	add	sp, #12
  35df10:	1c20      	adds	r0, r4, #0
  35df12:	bd30      	pop	{r4, r5, pc}
  35df14:	00315c8e 	.word	0x00315c8e
  35df18:	000021c0 	.word	0x000021c0
