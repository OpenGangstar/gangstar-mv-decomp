/* _ZN10AnimObject5ResetEv
 * AnimObject::Reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60218
 * Address: 0x00363021  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: AnimObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60218
 * Status: analysis listing
 */

00363020 <_ZN10AnimObject5ResetEv>:
  363020:	2201      	movs	r2, #1
  363022:	4252      	negs	r2, r2
  363024:	6102      	str	r2, [r0, #16]
  363026:	22fe      	movs	r2, #254
  363028:	2300      	movs	r3, #0
  36302a:	0592      	lsls	r2, r2, #22
  36302c:	6043      	str	r3, [r0, #4]
  36302e:	6083      	str	r3, [r0, #8]
  363030:	60c3      	str	r3, [r0, #12]
  363032:	6143      	str	r3, [r0, #20]
  363034:	61c2      	str	r2, [r0, #28]
  363036:	2300      	movs	r3, #0
  363038:	2220      	movs	r2, #32
  36303a:	6183      	str	r3, [r0, #24]
  36303c:	5483      	strb	r3, [r0, r2]
  36303e:	4770      	bx	lr
