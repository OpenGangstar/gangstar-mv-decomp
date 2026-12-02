/* _ZN8BehaviorD1Ev
 * Behavior::~Behavior()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70088
 * Address: 0x002c8f71  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70088
 * Status: analysis listing
 */

002c8f70 <_ZN8BehaviorD1Ev>:
  2c8f70:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c8f72:	4657      	mov	r7, sl
  2c8f74:	464e      	mov	r6, r9
  2c8f76:	4645      	mov	r5, r8
  2c8f78:	b4e0      	push	{r5, r6, r7}
  2c8f7a:	4b22      	ldr	r3, [pc, #136]	(2c9004 <_ZN8BehaviorD1Ev+0x94>)
  2c8f7c:	4a22      	ldr	r2, [pc, #136]	(2c9008 <_ZN8BehaviorD1Ev+0x98>)
  2c8f7e:	4682      	mov	sl, r0
  2c8f80:	447b      	add	r3, pc
  2c8f82:	589a      	ldr	r2, [r3, r2]
  2c8f84:	4656      	mov	r6, sl
  2c8f86:	3208      	adds	r2, #8
  2c8f88:	6002      	str	r2, [r0, #0]
  2c8f8a:	2200      	movs	r2, #0
  2c8f8c:	4691      	mov	r9, r2
  2c8f8e:	4690      	mov	r8, r2
  2c8f90:	68f3      	ldr	r3, [r6, #12]
  2c8f92:	2700      	movs	r7, #0
  2c8f94:	2b00      	cmp	r3, #0
  2c8f96:	dd11      	ble.n	2c8fbc <_ZN8BehaviorD1Ev+0x4c>
  2c8f98:	6975      	ldr	r5, [r6, #20]
  2c8f9a:	00bb      	lsls	r3, r7, #2
  2c8f9c:	18ed      	adds	r5, r5, r3
  2c8f9e:	682c      	ldr	r4, [r5, #0]
  2c8fa0:	2c00      	cmp	r4, #0
  2c8fa2:	d005      	beq.n	2c8fb0 <_ZN8BehaviorD1Ev+0x40>
  2c8fa4:	1c20      	adds	r0, r4, #0
  2c8fa6:	f7ff ff89 	bl	2c8ebc <_ZN8Behavior5ChildD1Ev>
  2c8faa:	1c20      	adds	r0, r4, #0
  2c8fac:	f7b8 fa3a 	bl	281424 <_ZdlPv>
  2c8fb0:	4643      	mov	r3, r8
  2c8fb2:	602b      	str	r3, [r5, #0]
  2c8fb4:	68f3      	ldr	r3, [r6, #12]
  2c8fb6:	3701      	adds	r7, #1
  2c8fb8:	42bb      	cmp	r3, r7
  2c8fba:	dced      	bgt.n	2c8f98 <_ZN8BehaviorD1Ev+0x28>
  2c8fbc:	6970      	ldr	r0, [r6, #20]
  2c8fbe:	2800      	cmp	r0, #0
  2c8fc0:	d001      	beq.n	2c8fc6 <_ZN8BehaviorD1Ev+0x56>
  2c8fc2:	f7b8 fa29 	bl	281418 <_ZdaPv>
  2c8fc6:	2301      	movs	r3, #1
  2c8fc8:	4642      	mov	r2, r8
  2c8fca:	4499      	add	r9, r3
  2c8fcc:	6172      	str	r2, [r6, #20]
  2c8fce:	464a      	mov	r2, r9
  2c8fd0:	3604      	adds	r6, #4
  2c8fd2:	2a02      	cmp	r2, #2
  2c8fd4:	d1dc      	bne.n	2c8f90 <_ZN8BehaviorD1Ev+0x20>
  2c8fd6:	4653      	mov	r3, sl
  2c8fd8:	6858      	ldr	r0, [r3, #4]
  2c8fda:	2800      	cmp	r0, #0
  2c8fdc:	d001      	beq.n	2c8fe2 <_ZN8BehaviorD1Ev+0x72>
  2c8fde:	f7b8 fa1b 	bl	281418 <_ZdaPv>
  2c8fe2:	4652      	mov	r2, sl
  2c8fe4:	6890      	ldr	r0, [r2, #8]
  2c8fe6:	2300      	movs	r3, #0
  2c8fe8:	6053      	str	r3, [r2, #4]
  2c8fea:	2800      	cmp	r0, #0
  2c8fec:	d001      	beq.n	2c8ff2 <_ZN8BehaviorD1Ev+0x82>
  2c8fee:	f7b8 fa13 	bl	281418 <_ZdaPv>
  2c8ff2:	4652      	mov	r2, sl
  2c8ff4:	2300      	movs	r3, #0
  2c8ff6:	4650      	mov	r0, sl
  2c8ff8:	6093      	str	r3, [r2, #8]
  2c8ffa:	bc1c      	pop	{r2, r3, r4}
  2c8ffc:	4690      	mov	r8, r2
  2c8ffe:	4699      	mov	r9, r3
  2c9000:	46a2      	mov	sl, r4
  2c9002:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c9004:	003aac04 	.word	0x003aac04
  2c9008:	000016a0 	.word	0x000016a0
