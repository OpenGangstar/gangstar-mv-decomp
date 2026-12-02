/* _ZN7Widgets10StatisticsC1Ev
 * Widgets::Statistics::Statistics()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68542
 * Address: 0x00360021  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68542
 * Status: analysis listing
 */

00360020 <_ZN7Widgets10StatisticsC1Ev>:
  360020:	b570      	push	{r4, r5, r6, lr}
  360022:	4d14      	ldr	r5, [pc, #80]	(360074 <_ZN7Widgets10StatisticsC1Ev+0x54>)
  360024:	4914      	ldr	r1, [pc, #80]	(360078 <_ZN7Widgets10StatisticsC1Ev+0x58>)
  360026:	1c04      	adds	r4, r0, #0
  360028:	447d      	add	r5, pc
  36002a:	1869      	adds	r1, r5, r1
  36002c:	f7ff fa62 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  360030:	4b12      	ldr	r3, [pc, #72]	(36007c <_ZN7Widgets10StatisticsC1Ev+0x5c>)
  360032:	2101      	movs	r1, #1
  360034:	4249      	negs	r1, r1
  360036:	58eb      	ldr	r3, [r5, r3]
  360038:	1c20      	adds	r0, r4, #0
  36003a:	2280      	movs	r2, #128
  36003c:	3308      	adds	r3, #8
  36003e:	6023      	str	r3, [r4, #0]
  360040:	2300      	movs	r3, #0
  360042:	6163      	str	r3, [r4, #20]
  360044:	61e3      	str	r3, [r4, #28]
  360046:	6223      	str	r3, [r4, #32]
  360048:	6263      	str	r3, [r4, #36]
  36004a:	6623      	str	r3, [r4, #96]
  36004c:	61a1      	str	r1, [r4, #24]
  36004e:	0052      	lsls	r2, r2, #1
  360050:	3064      	adds	r0, #100
  360052:	f71e ec82 	blx	27e958 <_stack+0x1fe958>
  360056:	490a      	ldr	r1, [pc, #40]	(360080 <_ZN7Widgets10StatisticsC1Ev+0x60>)
  360058:	68a0      	ldr	r0, [r4, #8]
  36005a:	1869      	adds	r1, r5, r1
  36005c:	f051 fc08 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  360060:	2200      	movs	r2, #0
  360062:	1c01      	adds	r1, r0, #0
  360064:	6260      	str	r0, [r4, #36]
  360066:	2300      	movs	r3, #0
  360068:	68a0      	ldr	r0, [r4, #8]
  36006a:	f050 fccf 	bl	3b0a0c <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib>
  36006e:	1c20      	adds	r0, r4, #0
  360070:	bd70      	pop	{r4, r5, r6, pc}
  360072:	46c0      	nop			(mov r8, r8)
  360074:	00313b5c 	.word	0x00313b5c
  360078:	fff505dc 	.word	0xfff505dc
  36007c:	00001264 	.word	0x00001264
  360080:	fff505f0 	.word	0xfff505f0
