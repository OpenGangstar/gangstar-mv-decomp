/* _ZN8BehaviorD2Ev
 * Behavior::~Behavior()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65341
 * Address: 0x002c8ed5  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65341
 * Status: analysis listing
 */

002c8ed4 <_ZN8BehaviorD2Ev>:
  2c8ed4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c8ed6:	4657      	mov	r7, sl
  2c8ed8:	464e      	mov	r6, r9
  2c8eda:	4645      	mov	r5, r8
  2c8edc:	b4e0      	push	{r5, r6, r7}
  2c8ede:	4b22      	ldr	r3, [pc, #136]	(2c8f68 <_ZN8BehaviorD2Ev+0x94>)
  2c8ee0:	4a22      	ldr	r2, [pc, #136]	(2c8f6c <_ZN8BehaviorD2Ev+0x98>)
  2c8ee2:	4682      	mov	sl, r0
  2c8ee4:	447b      	add	r3, pc
  2c8ee6:	589a      	ldr	r2, [r3, r2]
  2c8ee8:	4656      	mov	r6, sl
  2c8eea:	3208      	adds	r2, #8
  2c8eec:	6002      	str	r2, [r0, #0]
  2c8eee:	2200      	movs	r2, #0
  2c8ef0:	4691      	mov	r9, r2
  2c8ef2:	4690      	mov	r8, r2
  2c8ef4:	68f3      	ldr	r3, [r6, #12]
  2c8ef6:	2700      	movs	r7, #0
  2c8ef8:	2b00      	cmp	r3, #0
  2c8efa:	dd11      	ble.n	2c8f20 <_ZN8BehaviorD2Ev+0x4c>
  2c8efc:	6975      	ldr	r5, [r6, #20]
  2c8efe:	00bb      	lsls	r3, r7, #2
  2c8f00:	18ed      	adds	r5, r5, r3
  2c8f02:	682c      	ldr	r4, [r5, #0]
  2c8f04:	2c00      	cmp	r4, #0
  2c8f06:	d005      	beq.n	2c8f14 <_ZN8BehaviorD2Ev+0x40>
  2c8f08:	1c20      	adds	r0, r4, #0
  2c8f0a:	f7ff ffd7 	bl	2c8ebc <_ZN8Behavior5ChildD1Ev>
  2c8f0e:	1c20      	adds	r0, r4, #0
  2c8f10:	f7b8 fa88 	bl	281424 <_ZdlPv>
  2c8f14:	4643      	mov	r3, r8
  2c8f16:	602b      	str	r3, [r5, #0]
  2c8f18:	68f3      	ldr	r3, [r6, #12]
  2c8f1a:	3701      	adds	r7, #1
  2c8f1c:	42bb      	cmp	r3, r7
  2c8f1e:	dced      	bgt.n	2c8efc <_ZN8BehaviorD2Ev+0x28>
  2c8f20:	6970      	ldr	r0, [r6, #20]
  2c8f22:	2800      	cmp	r0, #0
  2c8f24:	d001      	beq.n	2c8f2a <_ZN8BehaviorD2Ev+0x56>
  2c8f26:	f7b8 fa77 	bl	281418 <_ZdaPv>
  2c8f2a:	2301      	movs	r3, #1
  2c8f2c:	4642      	mov	r2, r8
  2c8f2e:	4499      	add	r9, r3
  2c8f30:	6172      	str	r2, [r6, #20]
  2c8f32:	464a      	mov	r2, r9
  2c8f34:	3604      	adds	r6, #4
  2c8f36:	2a02      	cmp	r2, #2
  2c8f38:	d1dc      	bne.n	2c8ef4 <_ZN8BehaviorD2Ev+0x20>
  2c8f3a:	4653      	mov	r3, sl
  2c8f3c:	6858      	ldr	r0, [r3, #4]
  2c8f3e:	2800      	cmp	r0, #0
  2c8f40:	d001      	beq.n	2c8f46 <_ZN8BehaviorD2Ev+0x72>
  2c8f42:	f7b8 fa69 	bl	281418 <_ZdaPv>
  2c8f46:	4652      	mov	r2, sl
  2c8f48:	6890      	ldr	r0, [r2, #8]
  2c8f4a:	2300      	movs	r3, #0
  2c8f4c:	6053      	str	r3, [r2, #4]
  2c8f4e:	2800      	cmp	r0, #0
  2c8f50:	d001      	beq.n	2c8f56 <_ZN8BehaviorD2Ev+0x82>
  2c8f52:	f7b8 fa61 	bl	281418 <_ZdaPv>
  2c8f56:	4652      	mov	r2, sl
  2c8f58:	2300      	movs	r3, #0
  2c8f5a:	4650      	mov	r0, sl
  2c8f5c:	6093      	str	r3, [r2, #8]
  2c8f5e:	bc1c      	pop	{r2, r3, r4}
  2c8f60:	4690      	mov	r8, r2
  2c8f62:	4699      	mov	r9, r3
  2c8f64:	46a2      	mov	sl, r4
  2c8f66:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c8f68:	003aaca0 	.word	0x003aaca0
  2c8f6c:	000016a0 	.word	0x000016a0
