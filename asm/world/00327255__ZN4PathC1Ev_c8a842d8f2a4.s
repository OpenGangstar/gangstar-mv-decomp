/* _ZN4PathC1Ev
 * Path::Path()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62548
 * Address: 0x00327255  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: Path.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62548
 * Status: analysis listing
 */

00327254 <_ZN4PathC1Ev>:
  327254:	b570      	push	{r4, r5, r6, lr}
  327256:	4d0e      	ldr	r5, [pc, #56]	(327290 <_ZN4PathC1Ev+0x3c>)
  327258:	1c04      	adds	r4, r0, #0
  32725a:	f008 fd3f 	bl	32fcdc <_ZN14TransformationC2Ev>
  32725e:	4b0d      	ldr	r3, [pc, #52]	(327294 <_ZN4PathC1Ev+0x40>)
  327260:	447d      	add	r5, pc
  327262:	1c20      	adds	r0, r4, #0
  327264:	58eb      	ldr	r3, [r5, r3]
  327266:	3074      	adds	r0, #116
  327268:	3308      	adds	r3, #8
  32726a:	6023      	str	r3, [r4, #0]
  32726c:	2300      	movs	r3, #0
  32726e:	64e3      	str	r3, [r4, #76]
  327270:	6523      	str	r3, [r4, #80]
  327272:	6563      	str	r3, [r4, #84]
  327274:	65a3      	str	r3, [r4, #88]
  327276:	65e3      	str	r3, [r4, #92]
  327278:	6623      	str	r3, [r4, #96]
  32727a:	23fe      	movs	r3, #254
  32727c:	059b      	lsls	r3, r3, #22
  32727e:	6663      	str	r3, [r4, #100]
  327280:	2300      	movs	r3, #0
  327282:	66a3      	str	r3, [r4, #104]
  327284:	66e3      	str	r3, [r4, #108]
  327286:	6723      	str	r3, [r4, #112]
  327288:	f7ff ffb4 	bl	3271f4 <_ZNSt6vectorIf13GameAllocatorIfEEC1Ej.clone.1>
  32728c:	1c20      	adds	r0, r4, #0
  32728e:	bd70      	pop	{r4, r5, r6, pc}
  327290:	0034c924 	.word	0x0034c924
  327294:	0000051c 	.word	0x0000051c
