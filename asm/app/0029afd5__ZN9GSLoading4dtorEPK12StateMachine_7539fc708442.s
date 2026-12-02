/* _ZN9GSLoading4dtorEPK12StateMachine
 * GSLoading::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52944
 * Address: 0x0029afd5  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSLoading
 * Source file candidate: GSLoading.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52944
 * Status: analysis listing
 */

0029afd4 <_ZN9GSLoading4dtorEPK12StateMachine>:
  29afd4:	b570      	push	{r4, r5, r6, lr}
  29afd6:	4c1f      	ldr	r4, [pc, #124]	(29b054 <_ZN9GSLoading4dtorEPK12StateMachine+0x80>)
  29afd8:	4b1f      	ldr	r3, [pc, #124]	(29b058 <_ZN9GSLoading4dtorEPK12StateMachine+0x84>)
  29afda:	22fe      	movs	r2, #254
  29afdc:	447c      	add	r4, pc
  29afde:	58e3      	ldr	r3, [r4, r3]
  29afe0:	0592      	lsls	r2, r2, #22
  29afe2:	2501      	movs	r5, #1
  29afe4:	601a      	str	r2, [r3, #0]
  29afe6:	426d      	negs	r5, r5
  29afe8:	f0ba ff78 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29afec:	1c2a      	adds	r2, r5, #0
  29afee:	2107      	movs	r1, #7
  29aff0:	2300      	movs	r3, #0
  29aff2:	f0ba f93f 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  29aff6:	f0ba ff71 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29affa:	2108      	movs	r1, #8
  29affc:	2200      	movs	r2, #0
  29affe:	2300      	movs	r3, #0
  29b000:	f0b9 ff02 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  29b004:	f0ba ff6a 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b008:	2101      	movs	r1, #1
  29b00a:	1c2a      	adds	r2, r5, #0
  29b00c:	2300      	movs	r3, #0
  29b00e:	f0ba f931 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  29b012:	4b12      	ldr	r3, [pc, #72]	(29b05c <_ZN9GSLoading4dtorEPK12StateMachine+0x88>)
  29b014:	2201      	movs	r2, #1
  29b016:	4d12      	ldr	r5, [pc, #72]	(29b060 <_ZN9GSLoading4dtorEPK12StateMachine+0x8c>)
  29b018:	58e3      	ldr	r3, [r4, r3]
  29b01a:	1965      	adds	r5, r4, r5
  29b01c:	701a      	strb	r2, [r3, #0]
  29b01e:	4b11      	ldr	r3, [pc, #68]	(29b064 <_ZN9GSLoading4dtorEPK12StateMachine+0x90>)
  29b020:	58e3      	ldr	r3, [r4, r3]
  29b022:	6818      	ldr	r0, [r3, #0]
  29b024:	f0cc f90a 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  29b028:	f0ba ff58 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b02c:	f0b9 fca0 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29b030:	1c29      	adds	r1, r5, #0
  29b032:	2200      	movs	r2, #0
  29b034:	f116 fc7e 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29b038:	f0ba ff50 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29b03c:	f0b9 fc98 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29b040:	1c29      	adds	r1, r5, #0
  29b042:	2200      	movs	r2, #0
  29b044:	f116 fc76 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29b048:	4b07      	ldr	r3, [pc, #28]	(29b068 <_ZN9GSLoading4dtorEPK12StateMachine+0x94>)
  29b04a:	2200      	movs	r2, #0
  29b04c:	58e3      	ldr	r3, [r4, r3]
  29b04e:	701a      	strb	r2, [r3, #0]
  29b050:	bd70      	pop	{r4, r5, r6, pc}
  29b052:	46c0      	nop			(mov r8, r8)
  29b054:	003d8ba8 	.word	0x003d8ba8
  29b058:	0000174c 	.word	0x0000174c
  29b05c:	00002068 	.word	0x00002068
  29b060:	fff451e8 	.word	0xfff451e8
  29b064:	00000554 	.word	0x00000554
  29b068:	000025e0 	.word	0x000025e0
