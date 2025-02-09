package hashlib4cj.test_helper

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.*
@Test
class HashResultTest {
   @TestCase
   func test_equal():Unit{
      var hsResult1 = HashResult([1,2])
      var hsResult3 = HashResult([2,2])
      @Expect(hsResult1!=hsResult3)
   }
}