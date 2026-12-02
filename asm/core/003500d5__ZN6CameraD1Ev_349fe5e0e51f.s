/* _ZN6CameraD1Ev
 * Camera::~Camera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54360
 * Address: 0x003500d5  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera
 * Source file candidate: Camera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54360
 * Status: analysis listing
 */

003500d4 <_ZN6CameraD1Ev>:
  3500d4:	b570      	push	{r4, r5, r6, lr}
  3500d6:	4c0c      	ldr	r4, [pc, #48]	(350108 <_ZN6CameraD1Ev+0x34>)
  3500d8:	4b0c      	ldr	r3, [pc, #48]	(35010c <_ZN6CameraD1Ev+0x38>)
  3500da:	6a81      	ldr	r1, [r0, #40]
  3500dc:	447c      	add	r4, pc
  3500de:	58e3      	ldr	r3, [r4, r3]
  3500e0:	1c05      	adds	r5, r0, #0
  3500e2:	3308      	adds	r3, #8
  3500e4:	6003      	str	r3, [r0, #0]
  3500e6:	2900      	cmp	r1, #0
  3500e8:	d004      	beq.n	3500f4 <_ZN6CameraD1Ev+0x20>
  3500ea:	4b09      	ldr	r3, [pc, #36]	(350110 <_ZN6CameraD1Ev+0x3c>)
  3500ec:	58e3      	ldr	r3, [r4, r3]
  3500ee:	6818      	ldr	r0, [r3, #0]
  3500f0:	f21c fc6c 	bl	56c9cc <_ZN7b2World12DestroyJointEP7b2Joint>
  3500f4:	6a69      	ldr	r1, [r5, #36]
  3500f6:	2900      	cmp	r1, #0
  3500f8:	d004      	beq.n	350104 <_ZN6CameraD1Ev+0x30>
  3500fa:	4b05      	ldr	r3, [pc, #20]	(350110 <_ZN6CameraD1Ev+0x3c>)
  3500fc:	58e3      	ldr	r3, [r4, r3]
  3500fe:	6818      	ldr	r0, [r3, #0]
  350100:	f21c fd2e 	bl	56cb60 <_ZN7b2World11DestroyBodyEP6b2Body>
  350104:	1c28      	adds	r0, r5, #0
  350106:	bd70      	pop	{r4, r5, r6, pc}
  350108:	00323aa8 	.word	0x00323aa8
  35010c:	00003608 	.word	0x00003608
  350110:	000012ac 	.word	0x000012ac
