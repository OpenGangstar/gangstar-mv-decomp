/* Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit
 * Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53199
 * Address: 0x00372fd9  Size: 0x25c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53199
 * Status: analysis listing
 */

00372fd8 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit>:
  372fd8:	b5f0      	push	{r4, r5, r6, r7, lr}
  372fda:	4657      	mov	r7, sl
  372fdc:	464e      	mov	r6, r9
  372fde:	4645      	mov	r5, r8
  372fe0:	b4e0      	push	{r5, r6, r7}
  372fe2:	4d78      	ldr	r5, [pc, #480]	(3731c4 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x1ec>)
  372fe4:	4b78      	ldr	r3, [pc, #480]	(3731c8 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x1f0>)
  372fe6:	4c79      	ldr	r4, [pc, #484]	(3731cc <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x1f4>)
  372fe8:	447d      	add	r5, pc
  372fea:	58ee      	ldr	r6, [r5, r3]
  372fec:	192c      	adds	r4, r5, r4
  372fee:	27e2      	movs	r7, #226
  372ff0:	6830      	ldr	r0, [r6, #0]
  372ff2:	007f      	lsls	r7, r7, #1
  372ff4:	6803      	ldr	r3, [r0, #0]
  372ff6:	6d5b      	ldr	r3, [r3, #84]
  372ff8:	4798      	blx	r3
  372ffa:	6020      	str	r0, [r4, #0]
  372ffc:	1c01      	adds	r1, r0, #0
  372ffe:	6830      	ldr	r0, [r6, #0]
  373000:	4a73      	ldr	r2, [pc, #460]	(3731d0 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x1f8>)
  373002:	6803      	ldr	r3, [r0, #0]
  373004:	18aa      	adds	r2, r5, r2
  373006:	469c      	mov	ip, r3
  373008:	4b72      	ldr	r3, [pc, #456]	(3731d4 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x1fc>)
  37300a:	4698      	mov	r8, r3
  37300c:	4663      	mov	r3, ip
  37300e:	59db      	ldr	r3, [r3, r7]
  373010:	44a8      	add	r8, r5
  373012:	469c      	mov	ip, r3
  373014:	4643      	mov	r3, r8
  373016:	47e0      	blx	ip
  373018:	6060      	str	r0, [r4, #4]
  37301a:	6830      	ldr	r0, [r6, #0]
  37301c:	4b6e      	ldr	r3, [pc, #440]	(3731d8 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x200>)
  37301e:	4a6f      	ldr	r2, [pc, #444]	(3731dc <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x204>)
  373020:	6801      	ldr	r1, [r0, #0]
  373022:	469a      	mov	sl, r3
  373024:	44aa      	add	sl, r5
  373026:	468c      	mov	ip, r1
  373028:	4663      	mov	r3, ip
  37302a:	59db      	ldr	r3, [r3, r7]
  37302c:	18aa      	adds	r2, r5, r2
  37302e:	6821      	ldr	r1, [r4, #0]
  373030:	469c      	mov	ip, r3
  373032:	4653      	mov	r3, sl
  373034:	47e0      	blx	ip
  373036:	60a0      	str	r0, [r4, #8]
  373038:	6830      	ldr	r0, [r6, #0]
  37303a:	4a69      	ldr	r2, [pc, #420]	(3731e0 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x208>)
  37303c:	6821      	ldr	r1, [r4, #0]
  37303e:	6803      	ldr	r3, [r0, #0]
  373040:	18aa      	adds	r2, r5, r2
  373042:	59db      	ldr	r3, [r3, r7]
  373044:	469c      	mov	ip, r3
  373046:	4653      	mov	r3, sl
  373048:	47e0      	blx	ip
  37304a:	60e0      	str	r0, [r4, #12]
  37304c:	6830      	ldr	r0, [r6, #0]
  37304e:	4a65      	ldr	r2, [pc, #404]	(3731e4 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x20c>)
  373050:	6821      	ldr	r1, [r4, #0]
  373052:	6803      	ldr	r3, [r0, #0]
  373054:	18aa      	adds	r2, r5, r2
  373056:	59db      	ldr	r3, [r3, r7]
  373058:	469c      	mov	ip, r3
  37305a:	4643      	mov	r3, r8
  37305c:	47e0      	blx	ip
  37305e:	6120      	str	r0, [r4, #16]
  373060:	6830      	ldr	r0, [r6, #0]
  373062:	4b61      	ldr	r3, [pc, #388]	(3731e8 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x210>)
  373064:	4a61      	ldr	r2, [pc, #388]	(3731ec <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x214>)
  373066:	6801      	ldr	r1, [r0, #0]
  373068:	4699      	mov	r9, r3
  37306a:	44a9      	add	r9, r5
  37306c:	468c      	mov	ip, r1
  37306e:	4663      	mov	r3, ip
  373070:	59db      	ldr	r3, [r3, r7]
  373072:	18aa      	adds	r2, r5, r2
  373074:	6821      	ldr	r1, [r4, #0]
  373076:	469c      	mov	ip, r3
  373078:	464b      	mov	r3, r9
  37307a:	47e0      	blx	ip
  37307c:	6160      	str	r0, [r4, #20]
  37307e:	6830      	ldr	r0, [r6, #0]
  373080:	6823      	ldr	r3, [r4, #0]
  373082:	4a5b      	ldr	r2, [pc, #364]	(3731f0 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x218>)
  373084:	6801      	ldr	r1, [r0, #0]
  373086:	469a      	mov	sl, r3
  373088:	4b5a      	ldr	r3, [pc, #360]	(3731f4 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x21c>)
  37308a:	59c9      	ldr	r1, [r1, r7]
  37308c:	18aa      	adds	r2, r5, r2
  37308e:	18eb      	adds	r3, r5, r3
  373090:	468c      	mov	ip, r1
  373092:	4651      	mov	r1, sl
  373094:	47e0      	blx	ip
  373096:	61a0      	str	r0, [r4, #24]
  373098:	6830      	ldr	r0, [r6, #0]
  37309a:	4a57      	ldr	r2, [pc, #348]	(3731f8 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x220>)
  37309c:	6821      	ldr	r1, [r4, #0]
  37309e:	6803      	ldr	r3, [r0, #0]
  3730a0:	18aa      	adds	r2, r5, r2
  3730a2:	59db      	ldr	r3, [r3, r7]
  3730a4:	469c      	mov	ip, r3
  3730a6:	464b      	mov	r3, r9
  3730a8:	47e0      	blx	ip
  3730aa:	61e0      	str	r0, [r4, #28]
  3730ac:	6830      	ldr	r0, [r6, #0]
  3730ae:	4a53      	ldr	r2, [pc, #332]	(3731fc <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x224>)
  3730b0:	6821      	ldr	r1, [r4, #0]
  3730b2:	6803      	ldr	r3, [r0, #0]
  3730b4:	18aa      	adds	r2, r5, r2
  3730b6:	59db      	ldr	r3, [r3, r7]
  3730b8:	469c      	mov	ip, r3
  3730ba:	4643      	mov	r3, r8
  3730bc:	47e0      	blx	ip
  3730be:	6220      	str	r0, [r4, #32]
  3730c0:	6830      	ldr	r0, [r6, #0]
  3730c2:	4a4f      	ldr	r2, [pc, #316]	(373200 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x228>)
  3730c4:	6821      	ldr	r1, [r4, #0]
  3730c6:	6803      	ldr	r3, [r0, #0]
  3730c8:	18aa      	adds	r2, r5, r2
  3730ca:	59db      	ldr	r3, [r3, r7]
  3730cc:	469c      	mov	ip, r3
  3730ce:	464b      	mov	r3, r9
  3730d0:	47e0      	blx	ip
  3730d2:	6260      	str	r0, [r4, #36]
  3730d4:	6830      	ldr	r0, [r6, #0]
  3730d6:	4a4b      	ldr	r2, [pc, #300]	(373204 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x22c>)
  3730d8:	6821      	ldr	r1, [r4, #0]
  3730da:	6803      	ldr	r3, [r0, #0]
  3730dc:	18aa      	adds	r2, r5, r2
  3730de:	59db      	ldr	r3, [r3, r7]
  3730e0:	469c      	mov	ip, r3
  3730e2:	4643      	mov	r3, r8
  3730e4:	47e0      	blx	ip
  3730e6:	62a0      	str	r0, [r4, #40]
  3730e8:	6830      	ldr	r0, [r6, #0]
  3730ea:	4a47      	ldr	r2, [pc, #284]	(373208 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x230>)
  3730ec:	6821      	ldr	r1, [r4, #0]
  3730ee:	6803      	ldr	r3, [r0, #0]
  3730f0:	18aa      	adds	r2, r5, r2
  3730f2:	59db      	ldr	r3, [r3, r7]
  3730f4:	469c      	mov	ip, r3
  3730f6:	464b      	mov	r3, r9
  3730f8:	47e0      	blx	ip
  3730fa:	62e0      	str	r0, [r4, #44]
  3730fc:	6830      	ldr	r0, [r6, #0]
  3730fe:	4a43      	ldr	r2, [pc, #268]	(37320c <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x234>)
  373100:	6821      	ldr	r1, [r4, #0]
  373102:	6803      	ldr	r3, [r0, #0]
  373104:	18aa      	adds	r2, r5, r2
  373106:	59db      	ldr	r3, [r3, r7]
  373108:	469c      	mov	ip, r3
  37310a:	464b      	mov	r3, r9
  37310c:	47e0      	blx	ip
  37310e:	6320      	str	r0, [r4, #48]
  373110:	6830      	ldr	r0, [r6, #0]
  373112:	4a3f      	ldr	r2, [pc, #252]	(373210 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x238>)
  373114:	6821      	ldr	r1, [r4, #0]
  373116:	6803      	ldr	r3, [r0, #0]
  373118:	18aa      	adds	r2, r5, r2
  37311a:	59db      	ldr	r3, [r3, r7]
  37311c:	469c      	mov	ip, r3
  37311e:	4643      	mov	r3, r8
  373120:	47e0      	blx	ip
  373122:	6360      	str	r0, [r4, #52]
  373124:	6830      	ldr	r0, [r6, #0]
  373126:	4a3b      	ldr	r2, [pc, #236]	(373214 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x23c>)
  373128:	6821      	ldr	r1, [r4, #0]
  37312a:	6803      	ldr	r3, [r0, #0]
  37312c:	18aa      	adds	r2, r5, r2
  37312e:	59db      	ldr	r3, [r3, r7]
  373130:	469c      	mov	ip, r3
  373132:	4643      	mov	r3, r8
  373134:	47e0      	blx	ip
  373136:	63a0      	str	r0, [r4, #56]
  373138:	6830      	ldr	r0, [r6, #0]
  37313a:	4a37      	ldr	r2, [pc, #220]	(373218 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x240>)
  37313c:	6821      	ldr	r1, [r4, #0]
  37313e:	6803      	ldr	r3, [r0, #0]
  373140:	18aa      	adds	r2, r5, r2
  373142:	469c      	mov	ip, r3
  373144:	4b35      	ldr	r3, [pc, #212]	(37321c <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x244>)
  373146:	469a      	mov	sl, r3
  373148:	4663      	mov	r3, ip
  37314a:	59db      	ldr	r3, [r3, r7]
  37314c:	44aa      	add	sl, r5
  37314e:	469c      	mov	ip, r3
  373150:	4653      	mov	r3, sl
  373152:	47e0      	blx	ip
  373154:	63e0      	str	r0, [r4, #60]
  373156:	6830      	ldr	r0, [r6, #0]
  373158:	4a31      	ldr	r2, [pc, #196]	(373220 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x248>)
  37315a:	6821      	ldr	r1, [r4, #0]
  37315c:	6803      	ldr	r3, [r0, #0]
  37315e:	18aa      	adds	r2, r5, r2
  373160:	59db      	ldr	r3, [r3, r7]
  373162:	469c      	mov	ip, r3
  373164:	4653      	mov	r3, sl
  373166:	47e0      	blx	ip
  373168:	6420      	str	r0, [r4, #64]
  37316a:	6830      	ldr	r0, [r6, #0]
  37316c:	4a2d      	ldr	r2, [pc, #180]	(373224 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x24c>)
  37316e:	6821      	ldr	r1, [r4, #0]
  373170:	6803      	ldr	r3, [r0, #0]
  373172:	18aa      	adds	r2, r5, r2
  373174:	59db      	ldr	r3, [r3, r7]
  373176:	469c      	mov	ip, r3
  373178:	4653      	mov	r3, sl
  37317a:	47e0      	blx	ip
  37317c:	6460      	str	r0, [r4, #68]
  37317e:	6830      	ldr	r0, [r6, #0]
  373180:	4a29      	ldr	r2, [pc, #164]	(373228 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x250>)
  373182:	6821      	ldr	r1, [r4, #0]
  373184:	6803      	ldr	r3, [r0, #0]
  373186:	18aa      	adds	r2, r5, r2
  373188:	59db      	ldr	r3, [r3, r7]
  37318a:	469c      	mov	ip, r3
  37318c:	4643      	mov	r3, r8
  37318e:	47e0      	blx	ip
  373190:	64a0      	str	r0, [r4, #72]
  373192:	6830      	ldr	r0, [r6, #0]
  373194:	4a25      	ldr	r2, [pc, #148]	(37322c <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x254>)
  373196:	6821      	ldr	r1, [r4, #0]
  373198:	6803      	ldr	r3, [r0, #0]
  37319a:	18aa      	adds	r2, r5, r2
  37319c:	59db      	ldr	r3, [r3, r7]
  37319e:	469c      	mov	ip, r3
  3731a0:	464b      	mov	r3, r9
  3731a2:	47e0      	blx	ip
  3731a4:	64e0      	str	r0, [r4, #76]
  3731a6:	6830      	ldr	r0, [r6, #0]
  3731a8:	4a21      	ldr	r2, [pc, #132]	(373230 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeInit+0x258>)
  3731aa:	6821      	ldr	r1, [r4, #0]
  3731ac:	6803      	ldr	r3, [r0, #0]
  3731ae:	18aa      	adds	r2, r5, r2
  3731b0:	59de      	ldr	r6, [r3, r7]
  3731b2:	4643      	mov	r3, r8
  3731b4:	47b0      	blx	r6
  3731b6:	6520      	str	r0, [r4, #80]
  3731b8:	bc1c      	pop	{r2, r3, r4}
  3731ba:	4690      	mov	r8, r2
  3731bc:	4699      	mov	r9, r3
  3731be:	46a2      	mov	sl, r4
  3731c0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3731c2:	46c0      	nop			(mov r8, r8)
  3731c4:	00300b9c 	.word	0x00300b9c
  3731c8:	0000357c 	.word	0x0000357c
  3731cc:	00437e60 	.word	0x00437e60
  3731d0:	fff5201c 	.word	0xfff5201c
  3731d4:	fff52030 	.word	0xfff52030
  3731d8:	fff52040 	.word	0xfff52040
  3731dc:	fff52034 	.word	0xfff52034
  3731e0:	fff52048 	.word	0xfff52048
  3731e4:	fff52058 	.word	0xfff52058
  3731e8:	fff5206c 	.word	0xfff5206c
  3731ec:	fff52060 	.word	0xfff52060
  3731f0:	fff52070 	.word	0xfff52070
  3731f4:	fff5207c 	.word	0xfff5207c
  3731f8:	fff52094 	.word	0xfff52094
  3731fc:	fff520a0 	.word	0xfff520a0
  373200:	fff520ac 	.word	0xfff520ac
  373204:	fff520c0 	.word	0xfff520c0
  373208:	fff520d4 	.word	0xfff520d4
  37320c:	fff520e4 	.word	0xfff520e4
  373210:	fff520f8 	.word	0xfff520f8
  373214:	fff52108 	.word	0xfff52108
  373218:	fff52120 	.word	0xfff52120
  37321c:	fff52130 	.word	0xfff52130
  373220:	fff52138 	.word	0xfff52138
  373224:	fff52148 	.word	0xfff52148
  373228:	fff5215c 	.word	0xfff5215c
  37322c:	fff52170 	.word	0xfff52170
  373230:	fff52188 	.word	0xfff52188
