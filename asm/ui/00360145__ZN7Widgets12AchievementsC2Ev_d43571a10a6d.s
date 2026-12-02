/* _ZN7Widgets12AchievementsC2Ev
 * Widgets::Achievements::Achievements()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56880
 * Address: 0x00360145  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56880
 * Status: analysis listing
 */

00360144 <_ZN7Widgets12AchievementsC2Ev>:
  360144:	b570      	push	{r4, r5, r6, lr}
  360146:	4d12      	ldr	r5, [pc, #72]	(360190 <_ZN7Widgets12AchievementsC2Ev+0x4c>)
  360148:	4912      	ldr	r1, [pc, #72]	(360194 <_ZN7Widgets12AchievementsC2Ev+0x50>)
  36014a:	1c04      	adds	r4, r0, #0
  36014c:	447d      	add	r5, pc
  36014e:	1869      	adds	r1, r5, r1
  360150:	f7ff f9d0 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  360154:	4b10      	ldr	r3, [pc, #64]	(360198 <_ZN7Widgets12AchievementsC2Ev+0x54>)
  360156:	2201      	movs	r2, #1
  360158:	4910      	ldr	r1, [pc, #64]	(36019c <_ZN7Widgets12AchievementsC2Ev+0x58>)
  36015a:	58eb      	ldr	r3, [r5, r3]
  36015c:	4252      	negs	r2, r2
  36015e:	61a2      	str	r2, [r4, #24]
  360160:	3308      	adds	r3, #8
  360162:	6023      	str	r3, [r4, #0]
  360164:	6262      	str	r2, [r4, #36]
  360166:	2300      	movs	r3, #0
  360168:	228c      	movs	r2, #140
  36016a:	50a3      	str	r3, [r4, r2]
  36016c:	1869      	adds	r1, r5, r1
  36016e:	6163      	str	r3, [r4, #20]
  360170:	61e3      	str	r3, [r4, #28]
  360172:	6223      	str	r3, [r4, #32]
  360174:	62a3      	str	r3, [r4, #40]
  360176:	68a0      	ldr	r0, [r4, #8]
  360178:	f051 fb7a 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  36017c:	2200      	movs	r2, #0
  36017e:	1c01      	adds	r1, r0, #0
  360180:	62a0      	str	r0, [r4, #40]
  360182:	2300      	movs	r3, #0
  360184:	68a0      	ldr	r0, [r4, #8]
  360186:	f050 fc41 	bl	3b0a0c <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib>
  36018a:	1c20      	adds	r0, r4, #0
  36018c:	bd70      	pop	{r4, r5, r6, pc}
  36018e:	46c0      	nop			(mov r8, r8)
  360190:	00313a38 	.word	0x00313a38
  360194:	fff50608 	.word	0xfff50608
  360198:	00001f54 	.word	0x00001f54
  36019c:	fff5061c 	.word	0xfff5061c
