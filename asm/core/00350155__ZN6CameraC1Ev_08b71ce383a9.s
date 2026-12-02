/* _ZN6CameraC1Ev
 * Camera::Camera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46990
 * Address: 0x00350155  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera
 * Source file candidate: Camera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46990
 * Status: analysis listing
 */

00350154 <_ZN6CameraC1Ev>:
  350154:	b570      	push	{r4, r5, r6, lr}
  350156:	4b14      	ldr	r3, [pc, #80]	(3501a8 <_ZN6CameraC1Ev+0x54>)
  350158:	4a14      	ldr	r2, [pc, #80]	(3501ac <_ZN6CameraC1Ev+0x58>)
  35015a:	2121      	movs	r1, #33
  35015c:	447b      	add	r3, pc
  35015e:	589a      	ldr	r2, [r3, r2]
  350160:	1c04      	adds	r4, r0, #0
  350162:	3208      	adds	r2, #8
  350164:	6002      	str	r2, [r0, #0]
  350166:	2200      	movs	r2, #0
  350168:	6082      	str	r2, [r0, #8]
  35016a:	60c2      	str	r2, [r0, #12]
  35016c:	6102      	str	r2, [r0, #16]
  35016e:	6142      	str	r2, [r0, #20]
  350170:	6182      	str	r2, [r0, #24]
  350172:	61c2      	str	r2, [r0, #28]
  350174:	2200      	movs	r2, #0
  350176:	5442      	strb	r2, [r0, r1]
  350178:	6242      	str	r2, [r0, #36]
  35017a:	6282      	str	r2, [r0, #40]
  35017c:	4a0c      	ldr	r2, [pc, #48]	(3501b0 <_ZN6CameraC1Ev+0x5c>)
  35017e:	589d      	ldr	r5, [r3, r2]
  350180:	682a      	ldr	r2, [r5, #0]
  350182:	2a00      	cmp	r2, #0
  350184:	d001      	beq.n	35018a <_ZN6CameraC1Ev+0x36>
  350186:	1c20      	adds	r0, r4, #0
  350188:	bd70      	pop	{r4, r5, r6, pc}
  35018a:	490a      	ldr	r1, [pc, #40]	(3501b4 <_ZN6CameraC1Ev+0x60>)
  35018c:	2216      	movs	r2, #22
  35018e:	2058      	movs	r0, #88
  350190:	1859      	adds	r1, r3, r1
  350192:	2301      	movs	r3, #1
  350194:	f731 f9c4 	bl	281520 <_Z11CustomAllocjPKcii>
  350198:	2101      	movs	r1, #1
  35019a:	1c06      	adds	r6, r0, #0
  35019c:	2200      	movs	r2, #0
  35019e:	2300      	movs	r3, #0
  3501a0:	f758 fa26 	bl	2a85f0 <_ZN16PhysicAttributesC1EiP6b2Bodyb>
  3501a4:	602e      	str	r6, [r5, #0]
  3501a6:	e7ee      	b.n	350186 <_ZN6CameraC1Ev+0x32>
  3501a8:	00323a28 	.word	0x00323a28
  3501ac:	00003608 	.word	0x00003608
  3501b0:	00000a24 	.word	0x00000a24
  3501b4:	fff4ef6c 	.word	0xfff4ef6c
