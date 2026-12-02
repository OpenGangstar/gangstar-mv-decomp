/* _Z14DeviceKeyPressi
 * DeviceKeyPress(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64267
 * Address: 0x00515055  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:DeviceKeyPress
 * Source file candidate: app.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64267
 * Status: analysis listing
 */

00515054 <_Z14DeviceKeyPressi>:
  515054:	b510      	push	{r4, lr}
  515056:	4b05      	ldr	r3, [pc, #20]	(51506c <_Z14DeviceKeyPressi+0x18>)
  515058:	4a05      	ldr	r2, [pc, #20]	(515070 <_Z14DeviceKeyPressi+0x1c>)
  51505a:	1c01      	adds	r1, r0, #0
  51505c:	447b      	add	r3, pc
  51505e:	589b      	ldr	r3, [r3, r2]
  515060:	6818      	ldr	r0, [r3, #0]
  515062:	6803      	ldr	r3, [r0, #0]
  515064:	6a9b      	ldr	r3, [r3, #40]
  515066:	4798      	blx	r3
  515068:	bd10      	pop	{r4, pc}
  51506a:	46c0      	nop			(mov r8, r8)
  51506c:	0015eb28 	.word	0x0015eb28
  515070:	000009d0 	.word	0x000009d0
