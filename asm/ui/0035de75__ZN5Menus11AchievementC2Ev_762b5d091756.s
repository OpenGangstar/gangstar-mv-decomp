/* _ZN5Menus11AchievementC2Ev
 * Menus::Achievement::Achievement()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62512
 * Address: 0x0035de75  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62512
 * Status: analysis listing
 */

0035de74 <_ZN5Menus11AchievementC2Ev>:
  35de74:	b530      	push	{r4, r5, lr}
  35de76:	4d0c      	ldr	r5, [pc, #48]	(35dea8 <_ZN5Menus11AchievementC2Ev+0x34>)
  35de78:	490c      	ldr	r1, [pc, #48]	(35deac <_ZN5Menus11AchievementC2Ev+0x38>)
  35de7a:	b083      	sub	sp, #12
  35de7c:	447d      	add	r5, pc
  35de7e:	1869      	adds	r1, r5, r1
  35de80:	1c04      	adds	r4, r0, #0
  35de82:	f7fe fec3 	bl	35cc0c <_ZN9MenuStateC2EPKc>
  35de86:	4b0a      	ldr	r3, [pc, #40]	(35deb0 <_ZN5Menus11AchievementC2Ev+0x3c>)
  35de88:	1c20      	adds	r0, r4, #0
  35de8a:	a901      	add	r1, sp, #4
  35de8c:	58eb      	ldr	r3, [r5, r3]
  35de8e:	305c      	adds	r0, #92
  35de90:	2201      	movs	r2, #1
  35de92:	3308      	adds	r3, #8
  35de94:	6023      	str	r3, [r4, #0]
  35de96:	2300      	movs	r3, #0
  35de98:	6723      	str	r3, [r4, #112]
  35de9a:	230a      	movs	r3, #10
  35de9c:	9301      	str	r3, [sp, #4]
  35de9e:	f7fe ff35 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35dea2:	b003      	add	sp, #12
  35dea4:	1c20      	adds	r0, r4, #0
  35dea6:	bd30      	pop	{r4, r5, pc}
  35dea8:	00315d08 	.word	0x00315d08
  35deac:	fff48ea0 	.word	0xfff48ea0
  35deb0:	00000bb8 	.word	0x00000bb8
