/* _ZN7Widgets6IGMenuC2Ev
 * Widgets::IGMenu::IGMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54438
 * Address: 0x0035fbd5  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54438
 * Status: analysis listing
 */

0035fbd4 <_ZN7Widgets6IGMenuC2Ev>:
  35fbd4:	b570      	push	{r4, r5, r6, lr}
  35fbd6:	4d11      	ldr	r5, [pc, #68]	(35fc1c <_ZN7Widgets6IGMenuC2Ev+0x48>)
  35fbd8:	4911      	ldr	r1, [pc, #68]	(35fc20 <_ZN7Widgets6IGMenuC2Ev+0x4c>)
  35fbda:	1c04      	adds	r4, r0, #0
  35fbdc:	447d      	add	r5, pc
  35fbde:	1869      	adds	r1, r5, r1
  35fbe0:	f7ff fc88 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35fbe4:	4b0f      	ldr	r3, [pc, #60]	(35fc24 <_ZN7Widgets6IGMenuC2Ev+0x50>)
  35fbe6:	2205      	movs	r2, #5
  35fbe8:	6462      	str	r2, [r4, #68]
  35fbea:	58eb      	ldr	r3, [r5, r3]
  35fbec:	2201      	movs	r2, #1
  35fbee:	2120      	movs	r1, #32
  35fbf0:	3308      	adds	r3, #8
  35fbf2:	6023      	str	r3, [r4, #0]
  35fbf4:	2301      	movs	r3, #1
  35fbf6:	425b      	negs	r3, r3
  35fbf8:	63e3      	str	r3, [r4, #60]
  35fbfa:	6423      	str	r3, [r4, #64]
  35fbfc:	7622      	strb	r2, [r4, #24]
  35fbfe:	5462      	strb	r2, [r4, r1]
  35fc00:	2128      	movs	r1, #40
  35fc02:	5462      	strb	r2, [r4, r1]
  35fc04:	6163      	str	r3, [r4, #20]
  35fc06:	61e3      	str	r3, [r4, #28]
  35fc08:	6263      	str	r3, [r4, #36]
  35fc0a:	62e3      	str	r3, [r4, #44]
  35fc0c:	2130      	movs	r1, #48
  35fc0e:	6363      	str	r3, [r4, #52]
  35fc10:	2338      	movs	r3, #56
  35fc12:	5462      	strb	r2, [r4, r1]
  35fc14:	1c20      	adds	r0, r4, #0
  35fc16:	54e2      	strb	r2, [r4, r3]
  35fc18:	bd70      	pop	{r4, r5, r6, pc}
  35fc1a:	46c0      	nop			(mov r8, r8)
  35fc1c:	00313fa8 	.word	0x00313fa8
  35fc20:	fff50564 	.word	0xfff50564
  35fc24:	00002e10 	.word	0x00002e10
