/* _ZN7Mission4failEv
 * Mission::fail()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47691
 * Address: 0x002e4f05  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47691
 * Status: analysis listing
 */

002e4f04 <_ZN7Mission4failEv>:
  2e4f04:	b570      	push	{r4, r5, r6, lr}
  2e4f06:	4c12      	ldr	r4, [pc, #72]	(2e4f50 <_ZN7Mission4failEv+0x4c>)
  2e4f08:	6843      	ldr	r3, [r0, #4]
  2e4f0a:	1c05      	adds	r5, r0, #0
  2e4f0c:	447c      	add	r4, pc
  2e4f0e:	2b00      	cmp	r3, #0
  2e4f10:	db02      	blt.n	2e4f18 <_ZN7Mission4failEv+0x14>
  2e4f12:	69c3      	ldr	r3, [r0, #28]
  2e4f14:	2b04      	cmp	r3, #4
  2e4f16:	d000      	beq.n	2e4f1a <_ZN7Mission4failEv+0x16>
  2e4f18:	bd70      	pop	{r4, r5, r6, pc}
  2e4f1a:	2380      	movs	r3, #128
  2e4f1c:	58c2      	ldr	r2, [r0, r3]
  2e4f1e:	2101      	movs	r1, #1
  2e4f20:	4249      	negs	r1, r1
  2e4f22:	3201      	adds	r2, #1
  2e4f24:	50c2      	str	r2, [r0, r3]
  2e4f26:	2306      	movs	r3, #6
  2e4f28:	61c3      	str	r3, [r0, #28]
  2e4f2a:	2300      	movs	r3, #0
  2e4f2c:	6083      	str	r3, [r0, #8]
  2e4f2e:	60c3      	str	r3, [r0, #12]
  2e4f30:	f7ff fea8 	bl	2e4c84 <_ZN7Mission14setTextToPrintEi>
  2e4f34:	1c28      	adds	r0, r5, #0
  2e4f36:	f7ff fef3 	bl	2e4d20 <_ZN7Mission15clearConditionsEv>
  2e4f3a:	4b06      	ldr	r3, [pc, #24]	(2e4f54 <_ZN7Mission4failEv+0x50>)
  2e4f3c:	58e3      	ldr	r3, [r4, r3]
  2e4f3e:	6818      	ldr	r0, [r3, #0]
  2e4f40:	f043 f8ae 	bl	3280a0 <_ZN6Player17clearPhotoTargetsEv>
  2e4f44:	f7a3 fb6a 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  2e4f48:	f7e4 ffae 	bl	2c9ea8 <_ZN18WantedLevelManager16resetWantedLevelEv>
  2e4f4c:	e7e4      	b.n	2e4f18 <_ZN7Mission4failEv+0x14>
  2e4f4e:	46c0      	nop			(mov r8, r8)
  2e4f50:	0038ec78 	.word	0x0038ec78
  2e4f54:	00002844 	.word	0x00002844
