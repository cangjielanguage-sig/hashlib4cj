package hashlib4cj.test_helper

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash32.ELF
@Test
class ELFTest <:HashesBaseTest  {
   @TestCase
   func test_ELF():Unit{
      testStart(ELF())
   }
}