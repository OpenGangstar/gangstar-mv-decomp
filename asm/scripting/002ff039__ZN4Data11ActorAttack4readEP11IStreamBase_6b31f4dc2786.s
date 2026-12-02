/* _ZN4Data11ActorAttack4readEP11IStreamBase
 * Data::ActorAttack::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63198
 * Address: 0x002ff039  Size: 0x16c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorAttack
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63198
 * Status: analysis listing
 */

002ff038 <_ZN4Data11ActorAttack4readEP11IStreamBase>:
  2ff038:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ff03a:	4657      	mov	r7, sl
  2ff03c:	4646      	mov	r6, r8
  2ff03e:	b4c0      	push	{r6, r7}
  2ff040:	1d03      	adds	r3, r0, #4
  2ff042:	b083      	sub	sp, #12
  2ff044:	1c04      	adds	r4, r0, #0
  2ff046:	1c0d      	adds	r5, r1, #0
  2ff048:	1c08      	adds	r0, r1, #0
  2ff04a:	1c19      	adds	r1, r3, #0
  2ff04c:	4698      	mov	r8, r3
  2ff04e:	f7ca f807 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2ff052:	2301      	movs	r3, #1
  2ff054:	9301      	str	r3, [sp, #4]
  2ff056:	af01      	add	r7, sp, #4
  2ff058:	4e50      	ldr	r6, [pc, #320]	(2ff19c <_ZN4Data11ActorAttack4readEP11IStreamBase+0x164>)
  2ff05a:	783b      	ldrb	r3, [r7, #0]
  2ff05c:	447e      	add	r6, pc
  2ff05e:	2b00      	cmp	r3, #0
  2ff060:	d10f      	bne.n	2ff082 <_ZN4Data11ActorAttack4readEP11IStreamBase+0x4a>
  2ff062:	4643      	mov	r3, r8
  2ff064:	1de2      	adds	r2, r4, #7
  2ff066:	7810      	ldrb	r0, [r2, #0]
  2ff068:	7819      	ldrb	r1, [r3, #0]
  2ff06a:	4041      	eors	r1, r0
  2ff06c:	7019      	strb	r1, [r3, #0]
  2ff06e:	7810      	ldrb	r0, [r2, #0]
  2ff070:	4041      	eors	r1, r0
  2ff072:	7011      	strb	r1, [r2, #0]
  2ff074:	7818      	ldrb	r0, [r3, #0]
  2ff076:	3a01      	subs	r2, #1
  2ff078:	4041      	eors	r1, r0
  2ff07a:	7019      	strb	r1, [r3, #0]
  2ff07c:	3301      	adds	r3, #1
  2ff07e:	4293      	cmp	r3, r2
  2ff080:	d3f1      	bcc.n	2ff066 <_ZN4Data11ActorAttack4readEP11IStreamBase+0x2e>
  2ff082:	2308      	movs	r3, #8
  2ff084:	191b      	adds	r3, r3, r4
  2ff086:	1c19      	adds	r1, r3, #0
  2ff088:	1c28      	adds	r0, r5, #0
  2ff08a:	4698      	mov	r8, r3
  2ff08c:	f7c9 ffe8 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2ff090:	2301      	movs	r3, #1
  2ff092:	9301      	str	r3, [sp, #4]
  2ff094:	783b      	ldrb	r3, [r7, #0]
  2ff096:	2b00      	cmp	r3, #0
  2ff098:	d110      	bne.n	2ff0bc <_ZN4Data11ActorAttack4readEP11IStreamBase+0x84>
  2ff09a:	1c22      	adds	r2, r4, #0
  2ff09c:	4643      	mov	r3, r8
  2ff09e:	320b      	adds	r2, #11
  2ff0a0:	7810      	ldrb	r0, [r2, #0]
  2ff0a2:	7819      	ldrb	r1, [r3, #0]
  2ff0a4:	4041      	eors	r1, r0
  2ff0a6:	7019      	strb	r1, [r3, #0]
  2ff0a8:	7810      	ldrb	r0, [r2, #0]
  2ff0aa:	4041      	eors	r1, r0
  2ff0ac:	7011      	strb	r1, [r2, #0]
  2ff0ae:	7818      	ldrb	r0, [r3, #0]
  2ff0b0:	3a01      	subs	r2, #1
  2ff0b2:	4041      	eors	r1, r0
  2ff0b4:	7019      	strb	r1, [r3, #0]
  2ff0b6:	3301      	adds	r3, #1
  2ff0b8:	4293      	cmp	r3, r2
  2ff0ba:	d3f1      	bcc.n	2ff0a0 <_ZN4Data11ActorAttack4readEP11IStreamBase+0x68>
  2ff0bc:	230c      	movs	r3, #12
  2ff0be:	191b      	adds	r3, r3, r4
  2ff0c0:	1c19      	adds	r1, r3, #0
  2ff0c2:	1c28      	adds	r0, r5, #0
  2ff0c4:	4698      	mov	r8, r3
  2ff0c6:	f7c9 ffd3 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2ff0ca:	2301      	movs	r3, #1
  2ff0cc:	9301      	str	r3, [sp, #4]
  2ff0ce:	783b      	ldrb	r3, [r7, #0]
  2ff0d0:	2b00      	cmp	r3, #0
  2ff0d2:	d110      	bne.n	2ff0f6 <_ZN4Data11ActorAttack4readEP11IStreamBase+0xbe>
  2ff0d4:	1c22      	adds	r2, r4, #0
  2ff0d6:	4643      	mov	r3, r8
  2ff0d8:	320f      	adds	r2, #15
  2ff0da:	7810      	ldrb	r0, [r2, #0]
  2ff0dc:	7819      	ldrb	r1, [r3, #0]
  2ff0de:	4041      	eors	r1, r0
  2ff0e0:	7019      	strb	r1, [r3, #0]
  2ff0e2:	7810      	ldrb	r0, [r2, #0]
  2ff0e4:	4041      	eors	r1, r0
  2ff0e6:	7011      	strb	r1, [r2, #0]
  2ff0e8:	7818      	ldrb	r0, [r3, #0]
  2ff0ea:	3a01      	subs	r2, #1
  2ff0ec:	4041      	eors	r1, r0
  2ff0ee:	7019      	strb	r1, [r3, #0]
  2ff0f0:	3301      	adds	r3, #1
  2ff0f2:	4293      	cmp	r3, r2
  2ff0f4:	d3f1      	bcc.n	2ff0da <_ZN4Data11ActorAttack4readEP11IStreamBase+0xa2>
  2ff0f6:	6920      	ldr	r0, [r4, #16]
  2ff0f8:	2800      	cmp	r0, #0
  2ff0fa:	d001      	beq.n	2ff100 <_ZN4Data11ActorAttack4readEP11IStreamBase+0xc8>
  2ff0fc:	f782 f98c 	bl	281418 <_ZdaPv>
  2ff100:	4b27      	ldr	r3, [pc, #156]	(2ff1a0 <_ZN4Data11ActorAttack4readEP11IStreamBase+0x168>)
  2ff102:	68e0      	ldr	r0, [r4, #12]
  2ff104:	2264      	movs	r2, #100
  2ff106:	18f1      	adds	r1, r6, r3
  2ff108:	3001      	adds	r0, #1
  2ff10a:	4698      	mov	r8, r3
  2ff10c:	2302      	movs	r3, #2
  2ff10e:	f782 fa07 	bl	281520 <_Z11CustomAllocjPKcii>
  2ff112:	68e2      	ldr	r2, [r4, #12]
  2ff114:	1c01      	adds	r1, r0, #0
  2ff116:	6120      	str	r0, [r4, #16]
  2ff118:	2300      	movs	r3, #0
  2ff11a:	1c28      	adds	r0, r5, #0
  2ff11c:	f782 fbb4 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2ff120:	68e3      	ldr	r3, [r4, #12]
  2ff122:	6922      	ldr	r2, [r4, #16]
  2ff124:	2100      	movs	r1, #0
  2ff126:	1c28      	adds	r0, r5, #0
  2ff128:	54d1      	strb	r1, [r2, r3]
  2ff12a:	2314      	movs	r3, #20
  2ff12c:	191b      	adds	r3, r3, r4
  2ff12e:	1c19      	adds	r1, r3, #0
  2ff130:	469a      	mov	sl, r3
  2ff132:	f7c9 ff9d 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2ff136:	2301      	movs	r3, #1
  2ff138:	9301      	str	r3, [sp, #4]
  2ff13a:	783b      	ldrb	r3, [r7, #0]
  2ff13c:	2b00      	cmp	r3, #0
  2ff13e:	d110      	bne.n	2ff162 <_ZN4Data11ActorAttack4readEP11IStreamBase+0x12a>
  2ff140:	1c22      	adds	r2, r4, #0
  2ff142:	4653      	mov	r3, sl
  2ff144:	3217      	adds	r2, #23
  2ff146:	7810      	ldrb	r0, [r2, #0]
  2ff148:	7819      	ldrb	r1, [r3, #0]
  2ff14a:	4041      	eors	r1, r0
  2ff14c:	7019      	strb	r1, [r3, #0]
  2ff14e:	7810      	ldrb	r0, [r2, #0]
  2ff150:	4041      	eors	r1, r0
  2ff152:	7011      	strb	r1, [r2, #0]
  2ff154:	7818      	ldrb	r0, [r3, #0]
  2ff156:	3a01      	subs	r2, #1
  2ff158:	4041      	eors	r1, r0
  2ff15a:	7019      	strb	r1, [r3, #0]
  2ff15c:	3301      	adds	r3, #1
  2ff15e:	4293      	cmp	r3, r2
  2ff160:	d3f1      	bcc.n	2ff146 <_ZN4Data11ActorAttack4readEP11IStreamBase+0x10e>
  2ff162:	69a0      	ldr	r0, [r4, #24]
  2ff164:	2800      	cmp	r0, #0
  2ff166:	d001      	beq.n	2ff16c <_ZN4Data11ActorAttack4readEP11IStreamBase+0x134>
  2ff168:	f782 f956 	bl	281418 <_ZdaPv>
  2ff16c:	6960      	ldr	r0, [r4, #20]
  2ff16e:	4643      	mov	r3, r8
  2ff170:	18f1      	adds	r1, r6, r3
  2ff172:	226e      	movs	r2, #110
  2ff174:	2302      	movs	r3, #2
  2ff176:	3001      	adds	r0, #1
  2ff178:	f782 f9d2 	bl	281520 <_Z11CustomAllocjPKcii>
  2ff17c:	6962      	ldr	r2, [r4, #20]
  2ff17e:	1c01      	adds	r1, r0, #0
  2ff180:	61a0      	str	r0, [r4, #24]
  2ff182:	2300      	movs	r3, #0
  2ff184:	1c28      	adds	r0, r5, #0
  2ff186:	f782 fb7f 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2ff18a:	69a2      	ldr	r2, [r4, #24]
  2ff18c:	6963      	ldr	r3, [r4, #20]
  2ff18e:	2100      	movs	r1, #0
  2ff190:	b003      	add	sp, #12
  2ff192:	54d1      	strb	r1, [r2, r3]
  2ff194:	bc0c      	pop	{r2, r3}
  2ff196:	4690      	mov	r8, r2
  2ff198:	469a      	mov	sl, r3
  2ff19a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ff19c:	00374b28 	.word	0x00374b28
  2ff1a0:	fff48c6c 	.word	0xfff48c6c
