/* _ZN7Widgets12AchievementsC1Ev
 * Widgets::Achievements::Achievements()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52508
 * Address: 0x003600e9  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52508
 * Status: analysis listing
 */

003600e8 <_ZN7Widgets12AchievementsC1Ev>:
  3600e8:	b570      	push	{r4, r5, r6, lr}
  3600ea:	4d12      	ldr	r5, [pc, #72]	(360134 <_ZN7Widgets12AchievementsC1Ev+0x4c>)
  3600ec:	4912      	ldr	r1, [pc, #72]	(360138 <_ZN7Widgets12AchievementsC1Ev+0x50>)
  3600ee:	1c04      	adds	r4, r0, #0
  3600f0:	447d      	add	r5, pc
  3600f2:	1869      	adds	r1, r5, r1
  3600f4:	f7ff f9fe 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  3600f8:	4b10      	ldr	r3, [pc, #64]	(36013c <_ZN7Widgets12AchievementsC1Ev+0x54>)
  3600fa:	2201      	movs	r2, #1
  3600fc:	4910      	ldr	r1, [pc, #64]	(360140 <_ZN7Widgets12AchievementsC1Ev+0x58>)
  3600fe:	58eb      	ldr	r3, [r5, r3]
  360100:	4252      	negs	r2, r2
  360102:	61a2      	str	r2, [r4, #24]
  360104:	3308      	adds	r3, #8
  360106:	6023      	str	r3, [r4, #0]
  360108:	6262      	str	r2, [r4, #36]
  36010a:	2300      	movs	r3, #0
  36010c:	228c      	movs	r2, #140
  36010e:	50a3      	str	r3, [r4, r2]
  360110:	1869      	adds	r1, r5, r1
  360112:	6163      	str	r3, [r4, #20]
  360114:	61e3      	str	r3, [r4, #28]
  360116:	6223      	str	r3, [r4, #32]
  360118:	62a3      	str	r3, [r4, #40]
  36011a:	68a0      	ldr	r0, [r4, #8]
  36011c:	f051 fba8 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  360120:	2200      	movs	r2, #0
  360122:	1c01      	adds	r1, r0, #0
  360124:	62a0      	str	r0, [r4, #40]
  360126:	2300      	movs	r3, #0
  360128:	68a0      	ldr	r0, [r4, #8]
  36012a:	f050 fc6f 	bl	3b0a0c <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib>
  36012e:	1c20      	adds	r0, r4, #0
  360130:	bd70      	pop	{r4, r5, r6, pc}
  360132:	46c0      	nop			(mov r8, r8)
  360134:	00313a94 	.word	0x00313a94
  360138:	fff50608 	.word	0xfff50608
  36013c:	00001f54 	.word	0x00001f54
  360140:	fff5061c 	.word	0xfff5061c
