package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash_factory.crypto_factory.SHA3Factory

@Test
class EchoTest <: HashesBaseTest {
    @TestCase
    func echo_test(): Unit {
        testAll(SHA3Factory.creatEcho256())
    }
}