/* _ZN12MetroManager4initEv
 * MetroManager::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55790
 * Address: 0x00325009  Size: 0x22c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MetroManager
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55790
 * Status: analysis listing
 */

00325008 <_ZN12MetroManager4initEv>:
  325008:	b5f0      	push	{r4, r5, r6, r7, lr}
  32500a:	465f      	mov	r7, fp
  32500c:	4656      	mov	r6, sl
  32500e:	464d      	mov	r5, r9
  325010:	4644      	mov	r4, r8
  325012:	b4f0      	push	{r4, r5, r6, r7}
  325014:	4980      	ldr	r1, [pc, #512]	(325218 <_ZN12MetroManager4initEv+0x210>)
  325016:	4a81      	ldr	r2, [pc, #516]	(32521c <_ZN12MetroManager4initEv+0x214>)
  325018:	b0a7      	sub	sp, #156
  32501a:	468b      	mov	fp, r1
  32501c:	44fb      	add	fp, pc
  32501e:	4659      	mov	r1, fp
  325020:	588b      	ldr	r3, [r1, r2]
  325022:	9006      	str	r0, [sp, #24]
  325024:	9208      	str	r2, [sp, #32]
  325026:	681b      	ldr	r3, [r3, #0]
  325028:	9325      	str	r3, [sp, #148]
  32502a:	7b00      	ldrb	r0, [r0, #12]
  32502c:	2800      	cmp	r0, #0
  32502e:	d00e      	beq.n	32504e <_ZN12MetroManager4initEv+0x46>
  325030:	9908      	ldr	r1, [sp, #32]
  325032:	465a      	mov	r2, fp
  325034:	5853      	ldr	r3, [r2, r1]
  325036:	9a25      	ldr	r2, [sp, #148]
  325038:	681b      	ldr	r3, [r3, #0]
  32503a:	429a      	cmp	r2, r3
  32503c:	d000      	beq.n	325040 <_ZN12MetroManager4initEv+0x38>
  32503e:	e0e9      	b.n	325214 <_ZN12MetroManager4initEv+0x20c>
  325040:	b027      	add	sp, #156
  325042:	bc3c      	pop	{r2, r3, r4, r5}
  325044:	4690      	mov	r8, r2
  325046:	4699      	mov	r9, r3
  325048:	46a2      	mov	sl, r4
  32504a:	46ab      	mov	fp, r5
  32504c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32504e:	4b74      	ldr	r3, [pc, #464]	(325220 <_ZN12MetroManager4initEv+0x218>)
  325050:	ac13      	add	r4, sp, #76
  325052:	9309      	str	r3, [sp, #36]
  325054:	58cb      	ldr	r3, [r1, r3]
  325056:	4973      	ldr	r1, [pc, #460]	(325224 <_ZN12MetroManager4initEv+0x21c>)
  325058:	6818      	ldr	r0, [r3, #0]
  32505a:	4459      	add	r1, fp
  32505c:	6803      	ldr	r3, [r0, #0]
  32505e:	69db      	ldr	r3, [r3, #28]
  325060:	4798      	blx	r3
  325062:	1c21      	adds	r1, r4, #0
  325064:	9014      	str	r0, [sp, #80]
  325066:	f7a3 fffb 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  32506a:	2301      	movs	r3, #1
  32506c:	9312      	str	r3, [sp, #72]
  32506e:	ab12      	add	r3, sp, #72
  325070:	781b      	ldrb	r3, [r3, #0]
  325072:	2b00      	cmp	r3, #0
  325074:	d10f      	bne.n	325096 <_ZN12MetroManager4initEv+0x8e>
  325076:	466b      	mov	r3, sp
  325078:	334f      	adds	r3, #79
  32507a:	7819      	ldrb	r1, [r3, #0]
  32507c:	7822      	ldrb	r2, [r4, #0]
  32507e:	404a      	eors	r2, r1
  325080:	7022      	strb	r2, [r4, #0]
  325082:	7819      	ldrb	r1, [r3, #0]
  325084:	404a      	eors	r2, r1
  325086:	701a      	strb	r2, [r3, #0]
  325088:	7821      	ldrb	r1, [r4, #0]
  32508a:	3b01      	subs	r3, #1
  32508c:	404a      	eors	r2, r1
  32508e:	7022      	strb	r2, [r4, #0]
  325090:	3401      	adds	r4, #1
  325092:	429c      	cmp	r4, r3
  325094:	d3f1      	bcc.n	32507a <_ZN12MetroManager4initEv+0x72>
  325096:	4b64      	ldr	r3, [pc, #400]	(325228 <_ZN12MetroManager4initEv+0x220>)
  325098:	4659      	mov	r1, fp
  32509a:	ad0b      	add	r5, sp, #44
  32509c:	58cb      	ldr	r3, [r1, r3]
  32509e:	3308      	adds	r3, #8
  3250a0:	930b      	str	r3, [sp, #44]
  3250a2:	2300      	movs	r3, #0
  3250a4:	60ab      	str	r3, [r5, #8]
  3250a6:	616b      	str	r3, [r5, #20]
  3250a8:	9b13      	ldr	r3, [sp, #76]
  3250aa:	2b00      	cmp	r3, #0
  3250ac:	dd7b      	ble.n	3251a6 <_ZN12MetroManager4initEv+0x19e>
  3250ae:	2200      	movs	r2, #0
  3250b0:	9201      	str	r2, [sp, #4]
  3250b2:	4669      	mov	r1, sp
  3250b4:	4a5d      	ldr	r2, [pc, #372]	(32522c <_ZN12MetroManager4initEv+0x224>)
  3250b6:	3174      	adds	r1, #116
  3250b8:	ab19      	add	r3, sp, #100
  3250ba:	9103      	str	r1, [sp, #12]
  3250bc:	2196      	movs	r1, #150
  3250be:	4699      	mov	r9, r3
  3250c0:	9204      	str	r2, [sp, #16]
  3250c2:	2300      	movs	r3, #0
  3250c4:	0049      	lsls	r1, r1, #1
  3250c6:	465a      	mov	r2, fp
  3250c8:	ac15      	add	r4, sp, #84
  3250ca:	469a      	mov	sl, r3
  3250cc:	9107      	str	r1, [sp, #28]
  3250ce:	9202      	str	r2, [sp, #8]
  3250d0:	9a03      	ldr	r2, [sp, #12]
  3250d2:	4649      	mov	r1, r9
  3250d4:	6221      	str	r1, [r4, #32]
  3250d6:	4648      	mov	r0, r9
  3250d8:	2110      	movs	r1, #16
  3250da:	6262      	str	r2, [r4, #36]
  3250dc:	f7ff f81a 	bl	324114 <_ZN9stlp_priv12_String_baseIc13GameAllocatorIcEE17_M_allocate_blockEj>
  3250e0:	6a23      	ldr	r3, [r4, #32]
  3250e2:	4651      	mov	r1, sl
  3250e4:	4652      	mov	r2, sl
  3250e6:	7019      	strb	r1, [r3, #0]
  3250e8:	9914      	ldr	r1, [sp, #80]
  3250ea:	1c28      	adds	r0, r5, #0
  3250ec:	62a2      	str	r2, [r4, #40]
  3250ee:	62e2      	str	r2, [r4, #44]
  3250f0:	6322      	str	r2, [r4, #48]
  3250f2:	f7ff f829 	bl	324148 <_ZN4Data9MetroPath4readEP11IStreamBase>
  3250f6:	68ae      	ldr	r6, [r5, #8]
  3250f8:	1c30      	adds	r0, r6, #0
  3250fa:	f759 e9ca 	blx	27e490 <_stack+0x1fe490>
  3250fe:	1c31      	adds	r1, r6, #0
  325100:	1832      	adds	r2, r6, r0
  325102:	4648      	mov	r0, r9
  325104:	f7ff f994 	bl	324430 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_assignEPKcS5_>
  325108:	9902      	ldr	r1, [sp, #8]
  32510a:	9a04      	ldr	r2, [sp, #16]
  32510c:	588b      	ldr	r3, [r1, r2]
  32510e:	9a03      	ldr	r2, [sp, #12]
  325110:	4649      	mov	r1, r9
  325112:	6818      	ldr	r0, [r3, #0]
  325114:	6a63      	ldr	r3, [r4, #36]
  325116:	4293      	cmp	r3, r2
  325118:	d000      	beq.n	32511c <_ZN12MetroManager4initEv+0x114>
  32511a:	6921      	ldr	r1, [r4, #16]
  32511c:	2200      	movs	r2, #0
  32511e:	f778 fcd3 	bl	29dac8 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>
  325122:	6060      	str	r0, [r4, #4]
  325124:	68e8      	ldr	r0, [r5, #12]
  325126:	f759 ee34 	blx	27ed90 <_stack+0x1fed90>
  32512a:	4941      	ldr	r1, [pc, #260]	(325230 <_ZN12MetroManager4initEv+0x228>)
  32512c:	f75a e82e 	blx	27f18c <_stack+0x1ff18c>
  325130:	9b07      	ldr	r3, [sp, #28]
  325132:	4651      	mov	r1, sl
  325134:	60e0      	str	r0, [r4, #12]
  325136:	6363      	str	r3, [r4, #52]
  325138:	692b      	ldr	r3, [r5, #16]
  32513a:	63a1      	str	r1, [r4, #56]
  32513c:	2b00      	cmp	r3, #0
  32513e:	d013      	beq.n	325168 <_ZN12MetroManager4initEv+0x160>
  325140:	2600      	movs	r6, #0
  325142:	2700      	movs	r7, #0
  325144:	696b      	ldr	r3, [r5, #20]
  325146:	00b6      	lsls	r6, r6, #2
  325148:	6ae2      	ldr	r2, [r4, #44]
  32514a:	199e      	adds	r6, r3, r6
  32514c:	6b23      	ldr	r3, [r4, #48]
  32514e:	4690      	mov	r8, r2
  325150:	4598      	cmp	r8, r3
  325152:	d038      	beq.n	3251c6 <_ZN12MetroManager4initEv+0x1be>
  325154:	6833      	ldr	r3, [r6, #0]
  325156:	6013      	str	r3, [r2, #0]
  325158:	6ae3      	ldr	r3, [r4, #44]
  32515a:	3304      	adds	r3, #4
  32515c:	62e3      	str	r3, [r4, #44]
  32515e:	692b      	ldr	r3, [r5, #16]
  325160:	3701      	adds	r7, #1
  325162:	1c3e      	adds	r6, r7, #0
  325164:	42bb      	cmp	r3, r7
  325166:	d8ed      	bhi.n	325144 <_ZN12MetroManager4initEv+0x13c>
  325168:	9a02      	ldr	r2, [sp, #8]
  32516a:	9904      	ldr	r1, [sp, #16]
  32516c:	5853      	ldr	r3, [r2, r1]
  32516e:	219c      	movs	r1, #156
  325170:	6818      	ldr	r0, [r3, #0]
  325172:	f779 fe1d 	bl	29edb0 <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  325176:	6020      	str	r0, [r4, #0]
  325178:	6803      	ldr	r3, [r0, #0]
  32517a:	22b0      	movs	r2, #176
  32517c:	589b      	ldr	r3, [r3, r2]
  32517e:	4798      	blx	r3
  325180:	1c20      	adds	r0, r4, #0
  325182:	f7fe fdd3 	bl	323d2c <_ZN12MetroManager9MetroPath4initEv>
  325186:	1c21      	adds	r1, r4, #0
  325188:	9806      	ldr	r0, [sp, #24]
  32518a:	f7ff fe07 	bl	324d9c <_ZNSt6vectorIN12MetroManager9MetroPathE13GameAllocatorIS1_EE9push_backERKS1_>
  32518e:	1c20      	adds	r0, r4, #0
  325190:	f7fe fefa 	bl	323f88 <_ZN12MetroManager9MetroPathD1Ev>
  325194:	9b01      	ldr	r3, [sp, #4]
  325196:	3301      	adds	r3, #1
  325198:	9301      	str	r3, [sp, #4]
  32519a:	9901      	ldr	r1, [sp, #4]
  32519c:	9b13      	ldr	r3, [sp, #76]
  32519e:	428b      	cmp	r3, r1
  3251a0:	dc96      	bgt.n	3250d0 <_ZN12MetroManager4initEv+0xc8>
  3251a2:	9a02      	ldr	r2, [sp, #8]
  3251a4:	4693      	mov	fp, r2
  3251a6:	9a09      	ldr	r2, [sp, #36]
  3251a8:	4659      	mov	r1, fp
  3251aa:	588b      	ldr	r3, [r1, r2]
  3251ac:	a914      	add	r1, sp, #80
  3251ae:	6818      	ldr	r0, [r3, #0]
  3251b0:	6803      	ldr	r3, [r0, #0]
  3251b2:	695b      	ldr	r3, [r3, #20]
  3251b4:	4798      	blx	r3
  3251b6:	9906      	ldr	r1, [sp, #24]
  3251b8:	2301      	movs	r3, #1
  3251ba:	1c28      	adds	r0, r5, #0
  3251bc:	730b      	strb	r3, [r1, #12]
  3251be:	f7fe ff87 	bl	3240d0 <_ZN4Data9MetroPathD1Ev>
  3251c2:	2001      	movs	r0, #1
  3251c4:	e734      	b.n	325030 <_ZN12MetroManager4initEv+0x28>
  3251c6:	6aa3      	ldr	r3, [r4, #40]
  3251c8:	1ad3      	subs	r3, r2, r3
  3251ca:	109b      	asrs	r3, r3, #2
  3251cc:	2201      	movs	r2, #1
  3251ce:	2b00      	cmp	r3, #0
  3251d0:	d000      	beq.n	3251d4 <_ZN12MetroManager4initEv+0x1cc>
  3251d2:	1c1a      	adds	r2, r3, #0
  3251d4:	18d3      	adds	r3, r2, r3
  3251d6:	009b      	lsls	r3, r3, #2
  3251d8:	1c18      	adds	r0, r3, #0
  3251da:	9305      	str	r3, [sp, #20]
  3251dc:	f75c fa64 	bl	2816a8 <_Z11CustomAllocj>
  3251e0:	6aa1      	ldr	r1, [r4, #40]
  3251e2:	4642      	mov	r2, r8
  3251e4:	4683      	mov	fp, r0
  3251e6:	1a52      	subs	r2, r2, r1
  3251e8:	4690      	mov	r8, r2
  3251ea:	2a00      	cmp	r2, #0
  3251ec:	d10e      	bne.n	32520c <_ZN12MetroManager4initEv+0x204>
  3251ee:	6833      	ldr	r3, [r6, #0]
  3251f0:	1c06      	adds	r6, r0, #0
  3251f2:	2100      	movs	r1, #0
  3251f4:	c608      	stmia	r6!, {r3}
  3251f6:	6aa0      	ldr	r0, [r4, #40]
  3251f8:	f75c f8de 	bl	2813b8 <_Z10CustomFreePvi>
  3251fc:	9905      	ldr	r1, [sp, #20]
  3251fe:	465b      	mov	r3, fp
  325200:	62a3      	str	r3, [r4, #40]
  325202:	1c0b      	adds	r3, r1, #0
  325204:	445b      	add	r3, fp
  325206:	62e6      	str	r6, [r4, #44]
  325208:	6323      	str	r3, [r4, #48]
  32520a:	e7a8      	b.n	32515e <_ZN12MetroManager4initEv+0x156>
  32520c:	f759 e994 	blx	27e538 <_stack+0x1fe538>
  325210:	4440      	add	r0, r8
  325212:	e7ec      	b.n	3251ee <_ZN12MetroManager4initEv+0x1e6>
  325214:	f759 eb1c 	blx	27e850 <_stack+0x1fe850>
  325218:	0034eb68 	.word	0x0034eb68
  32521c:	00002ec8 	.word	0x00002ec8
  325220:	00000aac 	.word	0x00000aac
  325224:	fff4a1bc 	.word	0xfff4a1bc
  325228:	0000295c 	.word	0x0000295c
  32522c:	000021ac 	.word	0x000021ac
  325230:	41de38e4 	.word	0x41de38e4
