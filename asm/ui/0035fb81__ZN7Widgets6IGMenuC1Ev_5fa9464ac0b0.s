/* _ZN7Widgets6IGMenuC1Ev
 * Widgets::IGMenu::IGMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59891
 * Address: 0x0035fb81  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59891
 * Status: analysis listing
 */

0035fb80 <_ZN7Widgets6IGMenuC1Ev>:
  35fb80:	b570      	push	{r4, r5, r6, lr}
  35fb82:	4d11      	ldr	r5, [pc, #68]	(35fbc8 <_ZN7Widgets6IGMenuC1Ev+0x48>)
  35fb84:	4911      	ldr	r1, [pc, #68]	(35fbcc <_ZN7Widgets6IGMenuC1Ev+0x4c>)
  35fb86:	1c04      	adds	r4, r0, #0
  35fb88:	447d      	add	r5, pc
  35fb8a:	1869      	adds	r1, r5, r1
  35fb8c:	f7ff fcb2 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35fb90:	4b0f      	ldr	r3, [pc, #60]	(35fbd0 <_ZN7Widgets6IGMenuC1Ev+0x50>)
  35fb92:	2205      	movs	r2, #5
  35fb94:	6462      	str	r2, [r4, #68]
  35fb96:	58eb      	ldr	r3, [r5, r3]
  35fb98:	2201      	movs	r2, #1
  35fb9a:	2120      	movs	r1, #32
  35fb9c:	3308      	adds	r3, #8
  35fb9e:	6023      	str	r3, [r4, #0]
  35fba0:	2301      	movs	r3, #1
  35fba2:	425b      	negs	r3, r3
  35fba4:	63e3      	str	r3, [r4, #60]
  35fba6:	6423      	str	r3, [r4, #64]
  35fba8:	7622      	strb	r2, [r4, #24]
  35fbaa:	5462      	strb	r2, [r4, r1]
  35fbac:	2128      	movs	r1, #40
  35fbae:	5462      	strb	r2, [r4, r1]
  35fbb0:	6163      	str	r3, [r4, #20]
  35fbb2:	61e3      	str	r3, [r4, #28]
  35fbb4:	6263      	str	r3, [r4, #36]
  35fbb6:	62e3      	str	r3, [r4, #44]
  35fbb8:	2130      	movs	r1, #48
  35fbba:	6363      	str	r3, [r4, #52]
  35fbbc:	2338      	movs	r3, #56
  35fbbe:	5462      	strb	r2, [r4, r1]
  35fbc0:	1c20      	adds	r0, r4, #0
  35fbc2:	54e2      	strb	r2, [r4, r3]
  35fbc4:	bd70      	pop	{r4, r5, r6, pc}
  35fbc6:	46c0      	nop			(mov r8, r8)
  35fbc8:	00313ffc 	.word	0x00313ffc
  35fbcc:	fff50564 	.word	0xfff50564
  35fbd0:	00002e10 	.word	0x00002e10
