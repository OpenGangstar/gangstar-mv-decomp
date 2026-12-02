/* _ZN15TouchScreenBaseC2Ev
 * TouchScreenBase::TouchScreenBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57083
 * Address: 0x00367029  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57083
 * Status: analysis listing
 */

00367028 <_ZN15TouchScreenBaseC2Ev>:
  367028:	b5f0      	push	{r4, r5, r6, r7, lr}
  36702a:	4647      	mov	r7, r8
  36702c:	b480      	push	{r7}
  36702e:	4b1e      	ldr	r3, [pc, #120]	(3670a8 <_ZN15TouchScreenBaseC2Ev+0x80>)
  367030:	4a1e      	ldr	r2, [pc, #120]	(3670ac <_ZN15TouchScreenBaseC2Ev+0x84>)
  367032:	491f      	ldr	r1, [pc, #124]	(3670b0 <_ZN15TouchScreenBaseC2Ev+0x88>)
  367034:	447b      	add	r3, pc
  367036:	589a      	ldr	r2, [r3, r2]
  367038:	5859      	ldr	r1, [r3, r1]
  36703a:	2400      	movs	r4, #0
  36703c:	3208      	adds	r2, #8
  36703e:	6002      	str	r2, [r0, #0]
  367040:	26e0      	movs	r6, #224
  367042:	1c02      	adds	r2, r0, #0
  367044:	4684      	mov	ip, r0
  367046:	3208      	adds	r2, #8
  367048:	3108      	adds	r1, #8
  36704a:	46a0      	mov	r8, r4
  36704c:	2700      	movs	r7, #0
  36704e:	0076      	lsls	r6, r6, #1
  367050:	1c15      	adds	r5, r2, #0
  367052:	3520      	adds	r5, #32
  367054:	2300      	movs	r3, #0
  367056:	4640      	mov	r0, r8
  367058:	702f      	strb	r7, [r5, #0]
  36705a:	3438      	adds	r4, #56
  36705c:	350c      	adds	r5, #12
  36705e:	6011      	str	r1, [r2, #0]
  367060:	8090      	strh	r0, [r2, #4]
  367062:	80d3      	strh	r3, [r2, #6]
  367064:	6091      	str	r1, [r2, #8]
  367066:	8193      	strh	r3, [r2, #12]
  367068:	81d3      	strh	r3, [r2, #14]
  36706a:	6111      	str	r1, [r2, #16]
  36706c:	8293      	strh	r3, [r2, #20]
  36706e:	82d3      	strh	r3, [r2, #22]
  367070:	702b      	strb	r3, [r5, #0]
  367072:	3238      	adds	r2, #56
  367074:	42b4      	cmp	r4, r6
  367076:	d1eb      	bne.n	367050 <_ZN15TouchScreenBaseC2Ev+0x28>
  367078:	22e8      	movs	r2, #232
  36707a:	4660      	mov	r0, ip
  36707c:	0052      	lsls	r2, r2, #1
  36707e:	2101      	movs	r1, #1
  367080:	5481      	strb	r1, [r0, r2]
  367082:	22ea      	movs	r2, #234
  367084:	0052      	lsls	r2, r2, #1
  367086:	5083      	str	r3, [r0, r2]
  367088:	4663      	mov	r3, ip
  36708a:	33c9      	adds	r3, #201
  36708c:	33ff      	adds	r3, #255
  36708e:	4a05      	ldr	r2, [pc, #20]	(3670a4 <_ZN15TouchScreenBaseC2Ev+0x7c>)
  367090:	4903      	ldr	r1, [pc, #12]	(3670a0 <_ZN15TouchScreenBaseC2Ev+0x78>)
  367092:	6019      	str	r1, [r3, #0]
  367094:	605a      	str	r2, [r3, #4]
  367096:	bc04      	pop	{r2}
  367098:	4690      	mov	r8, r2
  36709a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36709c:	46c0      	nop			(mov r8, r8)
  36709e:	46c0      	nop			(mov r8, r8)
  3670a0:	00000000 	.word	0x00000000
  3670a4:	00000000 	.word	0x00000000
  3670a8:	0030cb50 	.word	0x0030cb50
  3670ac:	00002a30 	.word	0x00002a30
  3670b0:	00001940 	.word	0x00001940
