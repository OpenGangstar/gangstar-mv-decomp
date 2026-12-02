/* _ZN4Data18ActorStopForObject4readEP11IStreamBase
 * Data::ActorStopForObject::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58521
 * Address: 0x002ffff9  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStopForObject
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58521
 * Status: analysis listing
 */

002ffff8 <_ZN4Data18ActorStopForObject4readEP11IStreamBase>:
  2ffff8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ffffa:	4647      	mov	r7, r8
  2ffffc:	b480      	push	{r7}
  2ffffe:	1d03      	adds	r3, r0, #4
  300000:	b082      	sub	sp, #8
  300002:	1c04      	adds	r4, r0, #0
  300004:	1c0e      	adds	r6, r1, #0
  300006:	1c08      	adds	r0, r1, #0
  300008:	1c19      	adds	r1, r3, #0
  30000a:	4698      	mov	r8, r3
  30000c:	f7c9 f828 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  300010:	2301      	movs	r3, #1
  300012:	9301      	str	r3, [sp, #4]
  300014:	af01      	add	r7, sp, #4
  300016:	4d27      	ldr	r5, [pc, #156]	(3000b4 <_ZN4Data18ActorStopForObject4readEP11IStreamBase+0xbc>)
  300018:	783b      	ldrb	r3, [r7, #0]
  30001a:	447d      	add	r5, pc
  30001c:	2b00      	cmp	r3, #0
  30001e:	d10f      	bne.n	300040 <_ZN4Data18ActorStopForObject4readEP11IStreamBase+0x48>
  300020:	4643      	mov	r3, r8
  300022:	1de2      	adds	r2, r4, #7
  300024:	7810      	ldrb	r0, [r2, #0]
  300026:	7819      	ldrb	r1, [r3, #0]
  300028:	4041      	eors	r1, r0
  30002a:	7019      	strb	r1, [r3, #0]
  30002c:	7810      	ldrb	r0, [r2, #0]
  30002e:	4041      	eors	r1, r0
  300030:	7011      	strb	r1, [r2, #0]
  300032:	7818      	ldrb	r0, [r3, #0]
  300034:	3a01      	subs	r2, #1
  300036:	4041      	eors	r1, r0
  300038:	7019      	strb	r1, [r3, #0]
  30003a:	3301      	adds	r3, #1
  30003c:	4293      	cmp	r3, r2
  30003e:	d3f1      	bcc.n	300024 <_ZN4Data18ActorStopForObject4readEP11IStreamBase+0x2c>
  300040:	2308      	movs	r3, #8
  300042:	191b      	adds	r3, r3, r4
  300044:	1c19      	adds	r1, r3, #0
  300046:	1c30      	adds	r0, r6, #0
  300048:	4698      	mov	r8, r3
  30004a:	f7c9 f811 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  30004e:	2301      	movs	r3, #1
  300050:	9301      	str	r3, [sp, #4]
  300052:	783b      	ldrb	r3, [r7, #0]
  300054:	2b00      	cmp	r3, #0
  300056:	d110      	bne.n	30007a <_ZN4Data18ActorStopForObject4readEP11IStreamBase+0x82>
  300058:	1c22      	adds	r2, r4, #0
  30005a:	4643      	mov	r3, r8
  30005c:	320b      	adds	r2, #11
  30005e:	7810      	ldrb	r0, [r2, #0]
  300060:	7819      	ldrb	r1, [r3, #0]
  300062:	4041      	eors	r1, r0
  300064:	7019      	strb	r1, [r3, #0]
  300066:	7810      	ldrb	r0, [r2, #0]
  300068:	4041      	eors	r1, r0
  30006a:	7011      	strb	r1, [r2, #0]
  30006c:	7818      	ldrb	r0, [r3, #0]
  30006e:	3a01      	subs	r2, #1
  300070:	4041      	eors	r1, r0
  300072:	7019      	strb	r1, [r3, #0]
  300074:	3301      	adds	r3, #1
  300076:	4293      	cmp	r3, r2
  300078:	d3f1      	bcc.n	30005e <_ZN4Data18ActorStopForObject4readEP11IStreamBase+0x66>
  30007a:	68e0      	ldr	r0, [r4, #12]
  30007c:	2800      	cmp	r0, #0
  30007e:	d001      	beq.n	300084 <_ZN4Data18ActorStopForObject4readEP11IStreamBase+0x8c>
  300080:	f781 f9ca 	bl	281418 <_ZdaPv>
  300084:	68a0      	ldr	r0, [r4, #8]
  300086:	490c      	ldr	r1, [pc, #48]	(3000b8 <_ZN4Data18ActorStopForObject4readEP11IStreamBase+0xc0>)
  300088:	4a0c      	ldr	r2, [pc, #48]	(3000bc <_ZN4Data18ActorStopForObject4readEP11IStreamBase+0xc4>)
  30008a:	2302      	movs	r3, #2
  30008c:	1869      	adds	r1, r5, r1
  30008e:	3001      	adds	r0, #1
  300090:	f781 fa46 	bl	281520 <_Z11CustomAllocjPKcii>
  300094:	68a2      	ldr	r2, [r4, #8]
  300096:	1c01      	adds	r1, r0, #0
  300098:	60e0      	str	r0, [r4, #12]
  30009a:	2300      	movs	r3, #0
  30009c:	1c30      	adds	r0, r6, #0
  30009e:	f781 fbf3 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3000a2:	68e2      	ldr	r2, [r4, #12]
  3000a4:	68a3      	ldr	r3, [r4, #8]
  3000a6:	2100      	movs	r1, #0
  3000a8:	b002      	add	sp, #8
  3000aa:	54d1      	strb	r1, [r2, r3]
  3000ac:	bc04      	pop	{r2}
  3000ae:	4690      	mov	r8, r2
  3000b0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3000b2:	46c0      	nop			(mov r8, r8)
  3000b4:	00373b6a 	.word	0x00373b6a
  3000b8:	fff48c6c 	.word	0xfff48c6c
  3000bc:	000004af 	.word	0x000004af
