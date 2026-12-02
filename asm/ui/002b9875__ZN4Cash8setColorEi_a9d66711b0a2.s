/* _ZN4Cash8setColorEi
 * Cash::setColor(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60046
 * Address: 0x002b9875  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: Cash.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60046
 * Status: analysis listing
 */

002b9874 <_ZN4Cash8setColorEi>:
  2b9874:	2901      	cmp	r1, #1
  2b9876:	d01a      	beq.n	2b98ae <_ZN4Cash8setColorEi+0x3a>
  2b9878:	2902      	cmp	r1, #2
  2b987a:	d00d      	beq.n	2b9898 <_ZN4Cash8setColorEi+0x24>
  2b987c:	2900      	cmp	r1, #0
  2b987e:	d10a      	bne.n	2b9896 <_ZN4Cash8setColorEi+0x22>
  2b9880:	2342      	movs	r3, #66
  2b9882:	6303      	str	r3, [r0, #48]
  2b9884:	2341      	movs	r3, #65
  2b9886:	65c3      	str	r3, [r0, #92]
  2b9888:	234c      	movs	r3, #76
  2b988a:	6603      	str	r3, [r0, #96]
  2b988c:	234d      	movs	r3, #77
  2b988e:	6643      	str	r3, [r0, #100]
  2b9890:	2301      	movs	r3, #1
  2b9892:	425b      	negs	r3, r3
  2b9894:	6683      	str	r3, [r0, #104]
  2b9896:	4770      	bx	lr
  2b9898:	235d      	movs	r3, #93
  2b989a:	6303      	str	r3, [r0, #48]
  2b989c:	235c      	movs	r3, #92
  2b989e:	65c3      	str	r3, [r0, #92]
  2b98a0:	2367      	movs	r3, #103
  2b98a2:	6603      	str	r3, [r0, #96]
  2b98a4:	2368      	movs	r3, #104
  2b98a6:	6643      	str	r3, [r0, #100]
  2b98a8:	2369      	movs	r3, #105
  2b98aa:	6683      	str	r3, [r0, #104]
  2b98ac:	e7f3      	b.n	2b9896 <_ZN4Cash8setColorEi+0x22>
  2b98ae:	234f      	movs	r3, #79
  2b98b0:	6303      	str	r3, [r0, #48]
  2b98b2:	234e      	movs	r3, #78
  2b98b4:	65c3      	str	r3, [r0, #92]
  2b98b6:	2359      	movs	r3, #89
  2b98b8:	6603      	str	r3, [r0, #96]
  2b98ba:	235a      	movs	r3, #90
  2b98bc:	6643      	str	r3, [r0, #100]
  2b98be:	235b      	movs	r3, #91
  2b98c0:	6683      	str	r3, [r0, #104]
  2b98c2:	e7e8      	b.n	2b9896 <_ZN4Cash8setColorEi+0x22>
