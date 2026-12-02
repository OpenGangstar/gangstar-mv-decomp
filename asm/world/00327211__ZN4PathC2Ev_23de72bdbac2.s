/* _ZN4PathC2Ev
 * Path::Path()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60035
 * Address: 0x00327211  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: Path.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60035
 * Status: analysis listing
 */

00327210 <_ZN4PathC2Ev>:
  327210:	b570      	push	{r4, r5, r6, lr}
  327212:	4d0e      	ldr	r5, [pc, #56]	(32724c <_ZN4PathC2Ev+0x3c>)
  327214:	1c04      	adds	r4, r0, #0
  327216:	f008 fd61 	bl	32fcdc <_ZN14TransformationC2Ev>
  32721a:	4b0d      	ldr	r3, [pc, #52]	(327250 <_ZN4PathC2Ev+0x40>)
  32721c:	447d      	add	r5, pc
  32721e:	1c20      	adds	r0, r4, #0
  327220:	58eb      	ldr	r3, [r5, r3]
  327222:	3074      	adds	r0, #116
  327224:	3308      	adds	r3, #8
  327226:	6023      	str	r3, [r4, #0]
  327228:	2300      	movs	r3, #0
  32722a:	64e3      	str	r3, [r4, #76]
  32722c:	6523      	str	r3, [r4, #80]
  32722e:	6563      	str	r3, [r4, #84]
  327230:	65a3      	str	r3, [r4, #88]
  327232:	65e3      	str	r3, [r4, #92]
  327234:	6623      	str	r3, [r4, #96]
  327236:	23fe      	movs	r3, #254
  327238:	059b      	lsls	r3, r3, #22
  32723a:	6663      	str	r3, [r4, #100]
  32723c:	2300      	movs	r3, #0
  32723e:	66a3      	str	r3, [r4, #104]
  327240:	66e3      	str	r3, [r4, #108]
  327242:	6723      	str	r3, [r4, #112]
  327244:	f7ff ffd6 	bl	3271f4 <_ZNSt6vectorIf13GameAllocatorIfEEC1Ej.clone.1>
  327248:	1c20      	adds	r0, r4, #0
  32724a:	bd70      	pop	{r4, r5, r6, pc}
  32724c:	0034c968 	.word	0x0034c968
  327250:	0000051c 	.word	0x0000051c
