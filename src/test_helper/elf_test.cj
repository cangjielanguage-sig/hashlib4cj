package hashlib4cj.test_helper

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash32.*
@Test
class ELFTest <:HashesBaseTest  {
   @TestCase
   func test_ELF():Unit{
      //testStart(ELF())
      @Expect(ELF().computeByte(19).getBytes(),ELF().computeBytes(20).getBytes())
      @Expect(AP().computeByte(19).toString(),"")
   }
}