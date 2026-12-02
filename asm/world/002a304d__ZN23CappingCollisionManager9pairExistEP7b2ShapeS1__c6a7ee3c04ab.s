/* _ZN23CappingCollisionManager9pairExistEP7b2ShapeS1_
 * CappingCollisionManager::pairExist(b2Shape*, b2Shape*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 45969
 * Address: 0x002a304d  Size: 0x4e
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CappingCollisionManager; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 45969
 * Status: analysis listing
 */

002a304c <_ZN23CappingCollisionManager9pairExistEP7b2ShapeS1_>:
  2a304c:	b530      	push	{r4, r5, lr}
  2a304e:	6843      	ldr	r3, [r0, #4]
  2a3050:	2b00      	cmp	r3, #0
  2a3052:	d017      	beq.n	2a3084 <_ZN23CappingCollisionManager9pairExistEP7b2ShapeS1_+0x38>
  2a3054:	1c05      	adds	r5, r0, #0
  2a3056:	691c      	ldr	r4, [r3, #16]
  2a3058:	428c      	cmp	r4, r1
  2a305a:	d304      	bcc.n	2a3066 <_ZN23CappingCollisionManager9pairExistEP7b2ShapeS1_+0x1a>
  2a305c:	428c      	cmp	r4, r1
  2a305e:	d809      	bhi.n	2a3074 <_ZN23CappingCollisionManager9pairExistEP7b2ShapeS1_+0x28>
  2a3060:	695c      	ldr	r4, [r3, #20]
  2a3062:	4294      	cmp	r4, r2
  2a3064:	d206      	bcs.n	2a3074 <_ZN23CappingCollisionManager9pairExistEP7b2ShapeS1_+0x28>
  2a3066:	68dc      	ldr	r4, [r3, #12]
  2a3068:	1c2b      	adds	r3, r5, #0
  2a306a:	2c00      	cmp	r4, #0
  2a306c:	d005      	beq.n	2a307a <_ZN23CappingCollisionManager9pairExistEP7b2ShapeS1_+0x2e>
  2a306e:	1c1d      	adds	r5, r3, #0
  2a3070:	1c23      	adds	r3, r4, #0
  2a3072:	e7f0      	b.n	2a3056 <_ZN23CappingCollisionManager9pairExistEP7b2ShapeS1_+0xa>
  2a3074:	689c      	ldr	r4, [r3, #8]
  2a3076:	2c00      	cmp	r4, #0
  2a3078:	d1f9      	bne.n	2a306e <_ZN23CappingCollisionManager9pairExistEP7b2ShapeS1_+0x22>
  2a307a:	4298      	cmp	r0, r3
  2a307c:	d002      	beq.n	2a3084 <_ZN23CappingCollisionManager9pairExistEP7b2ShapeS1_+0x38>
  2a307e:	691c      	ldr	r4, [r3, #16]
  2a3080:	428c      	cmp	r4, r1
  2a3082:	d901      	bls.n	2a3088 <_ZN23CappingCollisionManager9pairExistEP7b2ShapeS1_+0x3c>
  2a3084:	2000      	movs	r0, #0
  2a3086:	bd30      	pop	{r4, r5, pc}
  2a3088:	428c      	cmp	r4, r1
  2a308a:	d302      	bcc.n	2a3092 <_ZN23CappingCollisionManager9pairExistEP7b2ShapeS1_+0x46>
  2a308c:	6959      	ldr	r1, [r3, #20]
  2a308e:	4291      	cmp	r1, r2
  2a3090:	d8f8      	bhi.n	2a3084 <_ZN23CappingCollisionManager9pairExistEP7b2ShapeS1_+0x38>
  2a3092:	1a18      	subs	r0, r3, r0
  2a3094:	1e43      	subs	r3, r0, #1
  2a3096:	4198      	sbcs	r0, r3
  2a3098:	e7f5      	b.n	2a3086 <_ZN23CappingCollisionManager9pairExistEP7b2ShapeS1_+0x3a>
