/* _ZN5Menus3Map18EnableConfirmationEv
 * Menus::Map::EnableConfirmation()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55980
 * Address: 0x00359015  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55980
 * Status: analysis listing
 */

00359014 <_ZN5Menus3Map18EnableConfirmationEv>:
  359014:	b570      	push	{r4, r5, r6, lr}
  359016:	1c06      	adds	r6, r0, #0
  359018:	f7fc ff60 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35901c:	4c0f      	ldr	r4, [pc, #60]	(35905c <_ZN5Menus3Map18EnableConfirmationEv+0x48>)
  35901e:	2201      	movs	r2, #1
  359020:	2370      	movs	r3, #112
  359022:	54f2      	strb	r2, [r6, r3]
  359024:	4b0e      	ldr	r3, [pc, #56]	(359060 <_ZN5Menus3Map18EnableConfirmationEv+0x4c>)
  359026:	447c      	add	r4, pc
  359028:	1c05      	adds	r5, r0, #0
  35902a:	18e4      	adds	r4, r4, r3
  35902c:	1c21      	adds	r1, r4, #0
  35902e:	f7fc f979 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  359032:	1c06      	adds	r6, r0, #0
  359034:	f774 fe90 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  359038:	6840      	ldr	r0, [r0, #4]
  35903a:	f78b fe89 	bl	2e4d50 <_ZNK7Mission8getStateEv>
  35903e:	1f01      	subs	r1, r0, #4
  359040:	1e4b      	subs	r3, r1, #1
  359042:	4199      	sbcs	r1, r3
  359044:	4b07      	ldr	r3, [pc, #28]	(359064 <_ZN5Menus3Map18EnableConfirmationEv+0x50>)
  359046:	1c30      	adds	r0, r6, #0
  359048:	1a59      	subs	r1, r3, r1
  35904a:	f7ff ff57 	bl	358efc <_ZN5Menus6Dialog10SetMessageEi>
  35904e:	1c28      	adds	r0, r5, #0
  359050:	1c21      	adds	r1, r4, #0
  359052:	2200      	movs	r2, #0
  359054:	f7fc fa06 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  359058:	bd70      	pop	{r4, r5, r6, pc}
  35905a:	46c0      	nop			(mov r8, r8)
  35905c:	0031ab5e 	.word	0x0031ab5e
  359060:	fff453bc 	.word	0xfff453bc
  359064:	00001025 	.word	0x00001025
