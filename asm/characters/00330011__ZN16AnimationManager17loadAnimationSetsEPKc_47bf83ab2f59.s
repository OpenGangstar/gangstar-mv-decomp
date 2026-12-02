/* _ZN16AnimationManager17loadAnimationSetsEPKc
 * AnimationManager::loadAnimationSets(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68954
 * Address: 0x00330011  Size: 0xac
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68954
 * Status: analysis listing
 */

00330010 <_ZN16AnimationManager17loadAnimationSetsEPKc>:
  330010:	b5f0      	push	{r4, r5, r6, r7, lr}
  330012:	4647      	mov	r7, r8
  330014:	b480      	push	{r7}
  330016:	4e24      	ldr	r6, [pc, #144]	(3300a8 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x98>)
  330018:	4a24      	ldr	r2, [pc, #144]	(3300ac <_ZN16AnimationManager17loadAnimationSetsEPKc+0x9c>)
  33001a:	b082      	sub	sp, #8
  33001c:	447e      	add	r6, pc
  33001e:	58b3      	ldr	r3, [r6, r2]
  330020:	4690      	mov	r8, r2
  330022:	6818      	ldr	r0, [r3, #0]
  330024:	6803      	ldr	r3, [r0, #0]
  330026:	69db      	ldr	r3, [r3, #28]
  330028:	4798      	blx	r3
  33002a:	4669      	mov	r1, sp
  33002c:	9001      	str	r0, [sp, #4]
  33002e:	f799 f817 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  330032:	9c00      	ldr	r4, [sp, #0]
  330034:	491e      	ldr	r1, [pc, #120]	(3300b0 <_ZN16AnimationManager17loadAnimationSetsEPKc+0xa0>)
  330036:	20ad      	movs	r0, #173
  330038:	0080      	lsls	r0, r0, #2
  33003a:	4360      	muls	r0, r4
  33003c:	1871      	adds	r1, r6, r1
  33003e:	22ef      	movs	r2, #239
  330040:	2302      	movs	r3, #2
  330042:	f751 fa6d 	bl	281520 <_Z11CustomAllocjPKcii>
  330046:	2c00      	cmp	r4, #0
  330048:	d00b      	beq.n	330062 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x52>
  33004a:	491a      	ldr	r1, [pc, #104]	(3300b4 <_ZN16AnimationManager17loadAnimationSetsEPKc+0xa4>)
  33004c:	1c02      	adds	r2, r0, #0
  33004e:	2300      	movs	r3, #0
  330050:	5871      	ldr	r1, [r6, r1]
  330052:	3108      	adds	r1, #8
  330054:	25ad      	movs	r5, #173
  330056:	00ad      	lsls	r5, r5, #2
  330058:	3301      	adds	r3, #1
  33005a:	6011      	str	r1, [r2, #0]
  33005c:	1952      	adds	r2, r2, r5
  33005e:	429c      	cmp	r4, r3
  330060:	d1f8      	bne.n	330054 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x44>
  330062:	4f15      	ldr	r7, [pc, #84]	(3300b8 <_ZN16AnimationManager17loadAnimationSetsEPKc+0xa8>)
  330064:	59f3      	ldr	r3, [r6, r7]
  330066:	6018      	str	r0, [r3, #0]
  330068:	9b00      	ldr	r3, [sp, #0]
  33006a:	2b00      	cmp	r3, #0
  33006c:	dd10      	ble.n	330090 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x80>
  33006e:	2500      	movs	r5, #0
  330070:	2400      	movs	r4, #0
  330072:	e001      	b.n	330078 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x68>
  330074:	59f3      	ldr	r3, [r6, r7]
  330076:	6818      	ldr	r0, [r3, #0]
  330078:	1940      	adds	r0, r0, r5
  33007a:	6803      	ldr	r3, [r0, #0]
  33007c:	9901      	ldr	r1, [sp, #4]
  33007e:	3401      	adds	r4, #1
  330080:	685b      	ldr	r3, [r3, #4]
  330082:	4798      	blx	r3
  330084:	9b00      	ldr	r3, [sp, #0]
  330086:	22ad      	movs	r2, #173
  330088:	0092      	lsls	r2, r2, #2
  33008a:	18ad      	adds	r5, r5, r2
  33008c:	42a3      	cmp	r3, r4
  33008e:	dcf1      	bgt.n	330074 <_ZN16AnimationManager17loadAnimationSetsEPKc+0x64>
  330090:	4645      	mov	r5, r8
  330092:	5973      	ldr	r3, [r6, r5]
  330094:	a901      	add	r1, sp, #4
  330096:	6818      	ldr	r0, [r3, #0]
  330098:	6803      	ldr	r3, [r0, #0]
  33009a:	695b      	ldr	r3, [r3, #20]
  33009c:	4798      	blx	r3
  33009e:	b002      	add	sp, #8
  3300a0:	bc04      	pop	{r2}
  3300a2:	4690      	mov	r8, r2
  3300a4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3300a6:	46c0      	nop			(mov r8, r8)
  3300a8:	00343b68 	.word	0x00343b68
  3300ac:	00000aac 	.word	0x00000aac
  3300b0:	fff4a918 	.word	0xfff4a918
  3300b4:	00001e54 	.word	0x00001e54
  3300b8:	00003040 	.word	0x00003040
