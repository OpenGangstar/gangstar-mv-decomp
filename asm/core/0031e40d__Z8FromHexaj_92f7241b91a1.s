/* _Z8FromHexaj
 * FromHexa(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65081
 * Address: 0x0031e40d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FromHexa; source-marker subsystem differs:world
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65081
 * Status: analysis listing
 */

0031e40c <_Z8FromHexaj>:
  31e40c:	b510      	push	{r4, lr}
  31e40e:	b082      	sub	sp, #8
  31e410:	ab01      	add	r3, sp, #4
  31e412:	0a01      	lsrs	r1, r0, #8
  31e414:	0c02      	lsrs	r2, r0, #16
  31e416:	7059      	strb	r1, [r3, #1]
  31e418:	7098      	strb	r0, [r3, #2]
  31e41a:	701a      	strb	r2, [r3, #0]
  31e41c:	0e04      	lsrs	r4, r0, #24
  31e41e:	7859      	ldrb	r1, [r3, #1]
  31e420:	7818      	ldrb	r0, [r3, #0]
  31e422:	789a      	ldrb	r2, [r3, #2]
  31e424:	70dc      	strb	r4, [r3, #3]
  31e426:	78db      	ldrb	r3, [r3, #3]
  31e428:	0209      	lsls	r1, r1, #8
  31e42a:	0412      	lsls	r2, r2, #16
  31e42c:	4308      	orrs	r0, r1
  31e42e:	061b      	lsls	r3, r3, #24
  31e430:	4310      	orrs	r0, r2
  31e432:	b002      	add	sp, #8
  31e434:	4318      	orrs	r0, r3
  31e436:	bd10      	pop	{r4, pc}
