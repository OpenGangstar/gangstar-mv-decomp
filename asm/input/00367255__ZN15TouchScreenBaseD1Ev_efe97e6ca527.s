/* _ZN15TouchScreenBaseD1Ev
 * TouchScreenBase::~TouchScreenBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49510
 * Address: 0x00367255  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49510
 * Status: analysis listing
 */

00367254 <_ZN15TouchScreenBaseD1Ev>:
  367254:	b570      	push	{r4, r5, r6, lr}
  367256:	4d0e      	ldr	r5, [pc, #56]	(367290 <_ZN15TouchScreenBaseD1Ev+0x3c>)
  367258:	4b0e      	ldr	r3, [pc, #56]	(367294 <_ZN15TouchScreenBaseD1Ev+0x40>)
  36725a:	1c04      	adds	r4, r0, #0
  36725c:	447d      	add	r5, pc
  36725e:	58eb      	ldr	r3, [r5, r3]
  367260:	3308      	adds	r3, #8
  367262:	6003      	str	r3, [r0, #0]
  367264:	f7ff ffea 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  367268:	22c8      	movs	r2, #200
  36726a:	0052      	lsls	r2, r2, #1
  36726c:	18a3      	adds	r3, r4, r2
  36726e:	4a0a      	ldr	r2, [pc, #40]	(367298 <_ZN15TouchScreenBaseD1Ev+0x44>)
  367270:	1c21      	adds	r1, r4, #0
  367272:	3930      	subs	r1, #48
  367274:	58aa      	ldr	r2, [r5, r2]
  367276:	3208      	adds	r2, #8
  367278:	611a      	str	r2, [r3, #16]
  36727a:	609a      	str	r2, [r3, #8]
  36727c:	601a      	str	r2, [r3, #0]
  36727e:	3b38      	subs	r3, #56
  367280:	428b      	cmp	r3, r1
  367282:	d1f9      	bne.n	367278 <_ZN15TouchScreenBaseD1Ev+0x24>
  367284:	4b05      	ldr	r3, [pc, #20]	(36729c <_ZN15TouchScreenBaseD1Ev+0x48>)
  367286:	1c20      	adds	r0, r4, #0
  367288:	58eb      	ldr	r3, [r5, r3]
  36728a:	3308      	adds	r3, #8
  36728c:	6023      	str	r3, [r4, #0]
  36728e:	bd70      	pop	{r4, r5, r6, pc}
  367290:	0030c928 	.word	0x0030c928
  367294:	00002a30 	.word	0x00002a30
  367298:	00001940 	.word	0x00001940
  36729c:	00001d04 	.word	0x00001d04
