package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.hash_factory.crypto_factory.SHA3Factory
import hashlib4cj.crypto.sha3.echo.Echo512

@Test
class EchoTest <: HashesBaseTest {
    @TestCase
    func echo256_test(): Unit {
        testAll(SHA3Factory.creatEcho256())
    }
    
    @TestCase
    func echo512_test(): Unit {
        testAll(Echo512())
    }
}