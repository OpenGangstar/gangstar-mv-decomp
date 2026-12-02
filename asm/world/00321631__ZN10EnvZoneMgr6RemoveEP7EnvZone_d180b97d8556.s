/* _ZN10EnvZoneMgr6RemoveEP7EnvZone
 * EnvZoneMgr::Remove(EnvZone*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59838
 * Address: 0x00321631  Size: 0x46
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneMgr
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59838
 * Status: analysis listing
 */

00321630 <_ZN10EnvZoneMgr6RemoveEP7EnvZone>:
  321630:	b570      	push	{r4, r5, r6, lr}
  321632:	6945      	ldr	r5, [r0, #20]
  321634:	6986      	ldr	r6, [r0, #24]
  321636:	b082      	sub	sp, #8
  321638:	1b76      	subs	r6, r6, r5
  32163a:	10b6      	asrs	r6, r6, #2
  32163c:	2e00      	cmp	r6, #0
  32163e:	d00d      	beq.n	32165c <_ZN10EnvZoneMgr6RemoveEP7EnvZone+0x2c>
  321640:	682c      	ldr	r4, [r5, #0]
  321642:	2300      	movs	r3, #0
  321644:	1c2a      	adds	r2, r5, #0
  321646:	428c      	cmp	r4, r1
  321648:	d105      	bne.n	321656 <_ZN10EnvZoneMgr6RemoveEP7EnvZone+0x26>
  32164a:	e009      	b.n	321660 <_ZN10EnvZoneMgr6RemoveEP7EnvZone+0x30>
  32164c:	009a      	lsls	r2, r3, #2
  32164e:	18aa      	adds	r2, r5, r2
  321650:	6814      	ldr	r4, [r2, #0]
  321652:	428c      	cmp	r4, r1
  321654:	d004      	beq.n	321660 <_ZN10EnvZoneMgr6RemoveEP7EnvZone+0x30>
  321656:	3301      	adds	r3, #1
  321658:	42b3      	cmp	r3, r6
  32165a:	d3f7      	bcc.n	32164c <_ZN10EnvZoneMgr6RemoveEP7EnvZone+0x1c>
  32165c:	b002      	add	sp, #8
  32165e:	bd70      	pop	{r4, r5, r6, pc}
  321660:	1e71      	subs	r1, r6, #1
  321662:	008b      	lsls	r3, r1, #2
  321664:	595b      	ldr	r3, [r3, r5]
  321666:	3014      	adds	r0, #20
  321668:	6013      	str	r3, [r2, #0]
  32166a:	2300      	movs	r3, #0
  32166c:	aa01      	add	r2, sp, #4
  32166e:	9301      	str	r3, [sp, #4]
  321670:	f7ff ffca 	bl	321608 <_ZNSt6vectorIP7EnvZone13GameAllocatorIS1_EE6resizeEjRKS1_>
  321674:	e7f2      	b.n	32165c <_ZN10EnvZoneMgr6RemoveEP7EnvZone+0x2c>
