/* _ZN3Map11getInstanceEv
 * Map::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63859
 * Address: 0x002bb031  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Map
 * Source file candidate: Map.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63859
 * Status: analysis listing
 */

002bb030 <_ZN3Map11getInstanceEv>:
  2bb030:	b570      	push	{r4, r5, r6, lr}
  2bb032:	4b0a      	ldr	r3, [pc, #40]	(2bb05c <_ZN3Map11getInstanceEv+0x2c>)
  2bb034:	4a0a      	ldr	r2, [pc, #40]	(2bb060 <_ZN3Map11getInstanceEv+0x30>)
  2bb036:	447b      	add	r3, pc
  2bb038:	589d      	ldr	r5, [r3, r2]
  2bb03a:	682c      	ldr	r4, [r5, #0]
  2bb03c:	2c00      	cmp	r4, #0
  2bb03e:	d001      	beq.n	2bb044 <_ZN3Map11getInstanceEv+0x14>
  2bb040:	1c20      	adds	r0, r4, #0
  2bb042:	bd70      	pop	{r4, r5, r6, pc}
  2bb044:	4907      	ldr	r1, [pc, #28]	(2bb064 <_ZN3Map11getInstanceEv+0x34>)
  2bb046:	2217      	movs	r2, #23
  2bb048:	2054      	movs	r0, #84
  2bb04a:	1859      	adds	r1, r3, r1
  2bb04c:	2301      	movs	r3, #1
  2bb04e:	f7c6 fa67 	bl	281520 <_Z11CustomAllocjPKcii>
  2bb052:	1c04      	adds	r4, r0, #0
  2bb054:	f7ff ff40 	bl	2baed8 <_ZN3MapC1Ev>
  2bb058:	602c      	str	r4, [r5, #0]
  2bb05a:	e7f1      	b.n	2bb040 <_ZN3Map11getInstanceEv+0x10>
  2bb05c:	003b8b4e 	.word	0x003b8b4e
  2bb060:	00000a4c 	.word	0x00000a4c
  2bb064:	fff45ec0 	.word	0xfff45ec0
