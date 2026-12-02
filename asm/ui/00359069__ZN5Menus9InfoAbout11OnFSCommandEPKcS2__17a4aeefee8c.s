/* _ZN5Menus9InfoAbout11OnFSCommandEPKcS2_
 * Menus::InfoAbout::OnFSCommand(char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57146
 * Address: 0x00359069  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57146
 * Status: analysis listing
 */

00359068 <_ZN5Menus9InfoAbout11OnFSCommandEPKcS2_>:
  359068:	b570      	push	{r4, r5, r6, lr}
  35906a:	4b14      	ldr	r3, [pc, #80]	(3590bc <_ZN5Menus9InfoAbout11OnFSCommandEPKcS2_+0x54>)
  35906c:	4a14      	ldr	r2, [pc, #80]	(3590c0 <_ZN5Menus9InfoAbout11OnFSCommandEPKcS2_+0x58>)
  35906e:	1c04      	adds	r4, r0, #0
  359070:	447b      	add	r3, pc
  359072:	189b      	adds	r3, r3, r2
  359074:	1c08      	adds	r0, r1, #0
  359076:	1c19      	adds	r1, r3, #0
  359078:	f725 ebf0 	blx	27e85c <_stack+0x1fe85c>
  35907c:	2800      	cmp	r0, #0
  35907e:	d000      	beq.n	359082 <_ZN5Menus9InfoAbout11OnFSCommandEPKcS2_+0x1a>
  359080:	bd70      	pop	{r4, r5, r6, pc}
  359082:	f7fc ff2b 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  359086:	23f6      	movs	r3, #246
  359088:	005b      	lsls	r3, r3, #1
  35908a:	58c2      	ldr	r2, [r0, r3]
  35908c:	2300      	movs	r3, #0
  35908e:	2a0e      	cmp	r2, #14
  359090:	dc07      	bgt.n	3590a2 <_ZN5Menus9InfoAbout11OnFSCommandEPKcS2_+0x3a>
  359092:	2572      	movs	r5, #114
  359094:	1c18      	adds	r0, r3, #0
  359096:	5d61      	ldrb	r1, [r4, r5]
  359098:	f005 f87a 	bl	35e190 <_ZN7Widgets5About6UpdateEb>
  35909c:	2300      	movs	r3, #0
  35909e:	5563      	strb	r3, [r4, r5]
  3590a0:	e7ee      	b.n	359080 <_ZN5Menus9InfoAbout11OnFSCommandEPKcS2_+0x18>
  3590a2:	23f4      	movs	r3, #244
  3590a4:	005b      	lsls	r3, r3, #1
  3590a6:	58c3      	ldr	r3, [r0, r3]
  3590a8:	2572      	movs	r5, #114
  3590aa:	5d61      	ldrb	r1, [r4, r5]
  3590ac:	6b9b      	ldr	r3, [r3, #56]
  3590ae:	1c18      	adds	r0, r3, #0
  3590b0:	f005 f86e 	bl	35e190 <_ZN7Widgets5About6UpdateEb>
  3590b4:	2300      	movs	r3, #0
  3590b6:	5563      	strb	r3, [r4, r5]
  3590b8:	e7e2      	b.n	359080 <_ZN5Menus9InfoAbout11OnFSCommandEPKcS2_+0x18>
  3590ba:	46c0      	nop			(mov r8, r8)
  3590bc:	0031ab14 	.word	0x0031ab14
  3590c0:	fff4fda0 	.word	0xfff4fda0
