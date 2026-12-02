/* _ZN6CameraD2Ev
 * Camera::~Camera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53175
 * Address: 0x00350115  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera
 * Source file candidate: Camera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53175
 * Status: analysis listing
 */

00350114 <_ZN6CameraD2Ev>:
  350114:	b570      	push	{r4, r5, r6, lr}
  350116:	4c0c      	ldr	r4, [pc, #48]	(350148 <_ZN6CameraD2Ev+0x34>)
  350118:	4b0c      	ldr	r3, [pc, #48]	(35014c <_ZN6CameraD2Ev+0x38>)
  35011a:	6a81      	ldr	r1, [r0, #40]
  35011c:	447c      	add	r4, pc
  35011e:	58e3      	ldr	r3, [r4, r3]
  350120:	1c05      	adds	r5, r0, #0
  350122:	3308      	adds	r3, #8
  350124:	6003      	str	r3, [r0, #0]
  350126:	2900      	cmp	r1, #0
  350128:	d004      	beq.n	350134 <_ZN6CameraD2Ev+0x20>
  35012a:	4b09      	ldr	r3, [pc, #36]	(350150 <_ZN6CameraD2Ev+0x3c>)
  35012c:	58e3      	ldr	r3, [r4, r3]
  35012e:	6818      	ldr	r0, [r3, #0]
  350130:	f21c fc4c 	bl	56c9cc <_ZN7b2World12DestroyJointEP7b2Joint>
  350134:	6a69      	ldr	r1, [r5, #36]
  350136:	2900      	cmp	r1, #0
  350138:	d004      	beq.n	350144 <_ZN6CameraD2Ev+0x30>
  35013a:	4b05      	ldr	r3, [pc, #20]	(350150 <_ZN6CameraD2Ev+0x3c>)
  35013c:	58e3      	ldr	r3, [r4, r3]
  35013e:	6818      	ldr	r0, [r3, #0]
  350140:	f21c fd0e 	bl	56cb60 <_ZN7b2World11DestroyBodyEP6b2Body>
  350144:	1c28      	adds	r0, r5, #0
  350146:	bd70      	pop	{r4, r5, r6, pc}
  350148:	00323a68 	.word	0x00323a68
  35014c:	00003608 	.word	0x00003608
  350150:	000012ac 	.word	0x000012ac
