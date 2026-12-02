/* _ZN5Menus11AchievementD1Ev
 * Menus::Achievement::~Achievement()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49228
 * Address: 0x0035c24d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49228
 * Status: analysis listing
 */

0035c24c <_ZN5Menus11AchievementD1Ev>:
  35c24c:	b510      	push	{r4, lr}
  35c24e:	4b05      	ldr	r3, [pc, #20]	(35c264 <_ZN5Menus11AchievementD1Ev+0x18>)
  35c250:	4a05      	ldr	r2, [pc, #20]	(35c268 <_ZN5Menus11AchievementD1Ev+0x1c>)
  35c252:	1c04      	adds	r4, r0, #0
  35c254:	447b      	add	r3, pc
  35c256:	589a      	ldr	r2, [r3, r2]
  35c258:	3208      	adds	r2, #8
  35c25a:	6002      	str	r2, [r0, #0]
  35c25c:	f7ff ff98 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c260:	1c20      	adds	r0, r4, #0
  35c262:	bd10      	pop	{r4, pc}
  35c264:	00317930 	.word	0x00317930
  35c268:	00000bb8 	.word	0x00000bb8
