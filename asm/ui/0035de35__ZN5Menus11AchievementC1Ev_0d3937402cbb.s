/* _ZN5Menus11AchievementC1Ev
 * Menus::Achievement::Achievement()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54089
 * Address: 0x0035de35  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54089
 * Status: analysis listing
 */

0035de34 <_ZN5Menus11AchievementC1Ev>:
  35de34:	b530      	push	{r4, r5, lr}
  35de36:	4d0c      	ldr	r5, [pc, #48]	(35de68 <_ZN5Menus11AchievementC1Ev+0x34>)
  35de38:	490c      	ldr	r1, [pc, #48]	(35de6c <_ZN5Menus11AchievementC1Ev+0x38>)
  35de3a:	b083      	sub	sp, #12
  35de3c:	447d      	add	r5, pc
  35de3e:	1869      	adds	r1, r5, r1
  35de40:	1c04      	adds	r4, r0, #0
  35de42:	f7fe fee3 	bl	35cc0c <_ZN9MenuStateC2EPKc>
  35de46:	4b0a      	ldr	r3, [pc, #40]	(35de70 <_ZN5Menus11AchievementC1Ev+0x3c>)
  35de48:	1c20      	adds	r0, r4, #0
  35de4a:	a901      	add	r1, sp, #4
  35de4c:	58eb      	ldr	r3, [r5, r3]
  35de4e:	305c      	adds	r0, #92
  35de50:	2201      	movs	r2, #1
  35de52:	3308      	adds	r3, #8
  35de54:	6023      	str	r3, [r4, #0]
  35de56:	2300      	movs	r3, #0
  35de58:	6723      	str	r3, [r4, #112]
  35de5a:	230a      	movs	r3, #10
  35de5c:	9301      	str	r3, [sp, #4]
  35de5e:	f7fe ff55 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35de62:	b003      	add	sp, #12
  35de64:	1c20      	adds	r0, r4, #0
  35de66:	bd30      	pop	{r4, r5, pc}
  35de68:	00315d48 	.word	0x00315d48
  35de6c:	fff48ea0 	.word	0xfff48ea0
  35de70:	00000bb8 	.word	0x00000bb8
