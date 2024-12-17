package hashlib4cj.toolkit

import std.unittest.*
import std.unittest.testmacro.*

@Test
public class BitConverterTest {
    @TestCase
    public func testBoolBitConverter(): Unit {
        @Expect(getBytes(true),Array<Byte>([1]))
    }
}
