/* _ZN25CCustomBatchGridSceneNode9setLoadedEii
 * CCustomBatchGridSceneNode::setLoaded(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66981
 * Address: 0x002d4041  Size: 0x4e
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchGridSceneNode
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66981
 * Status: analysis listing
 */

002d4040 <_ZN25CCustomBatchGridSceneNode9setLoadedEii>:
  2d4040:	b570      	push	{r4, r5, r6, lr}
  2d4042:	b086      	sub	sp, #24
  2d4044:	1c15      	adds	r5, r2, #0
  2d4046:	23fe      	movs	r3, #254
  2d4048:	aa03      	add	r2, sp, #12
  2d404a:	6055      	str	r5, [r2, #4]
  2d404c:	9103      	str	r1, [sp, #12]
  2d404e:	005b      	lsls	r3, r3, #1
  2d4050:	1c04      	adds	r4, r0, #0
  2d4052:	1c0e      	adds	r6, r1, #0
  2d4054:	58c1      	ldr	r1, [r0, r3]
  2d4056:	2080      	movs	r0, #128
  2d4058:	0080      	lsls	r0, r0, #2
  2d405a:	5820      	ldr	r0, [r4, r0]
  2d405c:	4281      	cmp	r1, r0
  2d405e:	d00c      	beq.n	2d407a <_ZN25CCustomBatchGridSceneNode9setLoadedEii+0x3a>
  2d4060:	600e      	str	r6, [r1, #0]
  2d4062:	604d      	str	r5, [r1, #4]
  2d4064:	58e2      	ldr	r2, [r4, r3]
  2d4066:	3208      	adds	r2, #8
  2d4068:	50e2      	str	r2, [r4, r3]
  2d406a:	23f8      	movs	r3, #248
  2d406c:	005b      	lsls	r3, r3, #1
  2d406e:	50e6      	str	r6, [r4, r3]
  2d4070:	23fa      	movs	r3, #250
  2d4072:	005b      	lsls	r3, r3, #1
  2d4074:	b006      	add	sp, #24
  2d4076:	50e5      	str	r5, [r4, r3]
  2d4078:	bd70      	pop	{r4, r5, r6, pc}
  2d407a:	23fc      	movs	r3, #252
  2d407c:	005b      	lsls	r3, r3, #1
  2d407e:	18e0      	adds	r0, r4, r3
  2d4080:	2301      	movs	r3, #1
  2d4082:	9300      	str	r3, [sp, #0]
  2d4084:	9301      	str	r3, [sp, #4]
  2d4086:	ab05      	add	r3, sp, #20
  2d4088:	f7ff ff22 	bl	2d3ed0 <_ZNSt6vectorIN6glitch4core10position2dIiEESaIS3_EE22_M_insert_overflow_auxEPS3_RKS3_RKSt12__false_typejb>
  2d408c:	e7ed      	b.n	2d406a <_ZN25CCustomBatchGridSceneNode9setLoadedEii+0x2a>
