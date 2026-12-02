/* _ZN7Widgets6Arrows12SetPageCountEiib
 * Widgets::Arrows::SetPageCount(int, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66509
 * Address: 0x0035e0cd  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66509
 * Status: analysis listing
 */

0035e0cc <_ZN7Widgets6Arrows12SetPageCountEiib>:
  35e0cc:	b570      	push	{r4, r5, r6, lr}
  35e0ce:	6945      	ldr	r5, [r0, #20]
  35e0d0:	1c04      	adds	r4, r0, #0
  35e0d2:	6161      	str	r1, [r4, #20]
  35e0d4:	1a6e      	subs	r6, r5, r1
  35e0d6:	1e70      	subs	r0, r6, #1
  35e0d8:	4186      	sbcs	r6, r0
  35e0da:	1c0d      	adds	r5, r1, #0
  35e0dc:	2e00      	cmp	r6, #0
  35e0de:	d115      	bne.n	35e10c <_ZN7Widgets6Arrows12SetPageCountEiib+0x40>
  35e0e0:	2b00      	cmp	r3, #0
  35e0e2:	d113      	bne.n	35e10c <_ZN7Widgets6Arrows12SetPageCountEiib+0x40>
  35e0e4:	68e0      	ldr	r0, [r4, #12]
  35e0e6:	2800      	cmp	r0, #0
  35e0e8:	d009      	beq.n	35e0fe <_ZN7Widgets6Arrows12SetPageCountEiib+0x32>
  35e0ea:	2b00      	cmp	r3, #0
  35e0ec:	d101      	bne.n	35e0f2 <_ZN7Widgets6Arrows12SetPageCountEiib+0x26>
  35e0ee:	2e00      	cmp	r6, #0
  35e0f0:	d005      	beq.n	35e0fe <_ZN7Widgets6Arrows12SetPageCountEiib+0x32>
  35e0f2:	6803      	ldr	r3, [r0, #0]
  35e0f4:	1c21      	adds	r1, r4, #0
  35e0f6:	2202      	movs	r2, #2
  35e0f8:	6bdb      	ldr	r3, [r3, #60]
  35e0fa:	4798      	blx	r3
  35e0fc:	6965      	ldr	r5, [r4, #20]
  35e0fe:	6861      	ldr	r1, [r4, #4]
  35e100:	2301      	movs	r3, #1
  35e102:	2d01      	cmp	r5, #1
  35e104:	dd0d      	ble.n	35e122 <_ZN7Widgets6Arrows12SetPageCountEiib+0x56>
  35e106:	22ab      	movs	r2, #171
  35e108:	548b      	strb	r3, [r1, r2]
  35e10a:	bd70      	pop	{r4, r5, r6, pc}
  35e10c:	69a0      	ldr	r0, [r4, #24]
  35e10e:	2800      	cmp	r0, #0
  35e110:	dd09      	ble.n	35e126 <_ZN7Widgets6Arrows12SetPageCountEiib+0x5a>
  35e112:	3901      	subs	r1, #1
  35e114:	4281      	cmp	r1, r0
  35e116:	dc01      	bgt.n	35e11c <_ZN7Widgets6Arrows12SetPageCountEiib+0x50>
  35e118:	61a1      	str	r1, [r4, #24]
  35e11a:	e7e3      	b.n	35e0e4 <_ZN7Widgets6Arrows12SetPageCountEiib+0x18>
  35e11c:	1c01      	adds	r1, r0, #0
  35e11e:	61a1      	str	r1, [r4, #24]
  35e120:	e7e0      	b.n	35e0e4 <_ZN7Widgets6Arrows12SetPageCountEiib+0x18>
  35e122:	2300      	movs	r3, #0
  35e124:	e7ef      	b.n	35e106 <_ZN7Widgets6Arrows12SetPageCountEiib+0x3a>
  35e126:	428a      	cmp	r2, r1
  35e128:	da05      	bge.n	35e136 <_ZN7Widgets6Arrows12SetPageCountEiib+0x6a>
  35e12a:	2a00      	cmp	r2, #0
  35e12c:	db03      	blt.n	35e136 <_ZN7Widgets6Arrows12SetPageCountEiib+0x6a>
  35e12e:	2b00      	cmp	r3, #0
  35e130:	d101      	bne.n	35e136 <_ZN7Widgets6Arrows12SetPageCountEiib+0x6a>
  35e132:	61a2      	str	r2, [r4, #24]
  35e134:	e7d6      	b.n	35e0e4 <_ZN7Widgets6Arrows12SetPageCountEiib+0x18>
  35e136:	2200      	movs	r2, #0
  35e138:	61a2      	str	r2, [r4, #24]
  35e13a:	e7d3      	b.n	35e0e4 <_ZN7Widgets6Arrows12SetPageCountEiib+0x18>
