package hashlib4cj

import std.unittest.*
import std.unittest.testmacro.*

@Test
public class HashResultTest {
    @TestCase
    public func testGetUnit32(): Unit {
        let testData: UInt32 = 32
        @Expect(HashResult(32).getUInt32(), 32)
    }
}
