/* _Z15SafeDeleteArrayIN3vox10DataHandleEEvRPT_
 * void SafeDeleteArray<vox::DataHandle>(vox::DataHandle*&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65069
 * Address: 0x0036f939  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SafeDeleteArray; source-marker subsystem differs:audio
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65069
 * Status: analysis listing
 */

0036f938 <_Z15SafeDeleteArrayIN3vox10DataHandleEEvRPT_>:
  36f938:	b570      	push	{r4, r5, r6, lr}
  36f93a:	6803      	ldr	r3, [r0, #0]
  36f93c:	1c05      	adds	r5, r0, #0
  36f93e:	2b00      	cmp	r3, #0
  36f940:	d015      	beq.n	36f96e <_Z15SafeDeleteArrayIN3vox10DataHandleEEvRPT_+0x36>
  36f942:	1f1a      	subs	r2, r3, #4
  36f944:	6812      	ldr	r2, [r2, #0]
  36f946:	0090      	lsls	r0, r2, #2
  36f948:	1880      	adds	r0, r0, r2
  36f94a:	00c0      	lsls	r0, r0, #3
  36f94c:	1818      	adds	r0, r3, r0
  36f94e:	4283      	cmp	r3, r0
  36f950:	d101      	bne.n	36f956 <_Z15SafeDeleteArrayIN3vox10DataHandleEEvRPT_+0x1e>
  36f952:	e009      	b.n	36f968 <_Z15SafeDeleteArrayIN3vox10DataHandleEEvRPT_+0x30>
  36f954:	1c20      	adds	r0, r4, #0
  36f956:	1c04      	adds	r4, r0, #0
  36f958:	3c28      	subs	r4, #40
  36f95a:	6823      	ldr	r3, [r4, #0]
  36f95c:	1c20      	adds	r0, r4, #0
  36f95e:	681b      	ldr	r3, [r3, #0]
  36f960:	4798      	blx	r3
  36f962:	6828      	ldr	r0, [r5, #0]
  36f964:	42a0      	cmp	r0, r4
  36f966:	d1f5      	bne.n	36f954 <_Z15SafeDeleteArrayIN3vox10DataHandleEEvRPT_+0x1c>
  36f968:	3808      	subs	r0, #8
  36f96a:	f711 fd55 	bl	281418 <_ZdaPv>
  36f96e:	2300      	movs	r3, #0
  36f970:	602b      	str	r3, [r5, #0]
  36f972:	bd70      	pop	{r4, r5, r6, pc}
