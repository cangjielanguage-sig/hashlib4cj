package hashlib4cj.test

import std.unittest.*
import std.unittest.testmacro.*
import hashlib4cj.crypto.sha3.luffa.*

@Test
class LuffaTest <: HashesBaseTest {
    @TestCase
    func luffa256_test(): Unit {
        testAll(Luffa256())
    }
    @TestCase
    func luffa224_test(): Unit {
        testAll(Luffa224())
    }
    @TestCase
    func luffa384_test(): Unit {
        testAll(Luffa384())
    }

    @TestCase
    func luffa512_test(): Unit {
        testAll(Luffa512())
    }
}

// protected func testInitialization2() {
//     let random: Random = Random()
//     let hash = Luffa256()
//     for (i in 0..3) {
//         let hash2 = (ClassTypeInfo.of(hash).construct([]) as Luffa256).getOrThrow()
//         let v: Array<Byte> = random.nextBytes(i)
//         areEqual(ClassTypeInfo.of(hash),ClassTypeInfo.of(Luffa256()))

//         let h1: HashResult = hash.computeBytes(v)
//         let h2: HashResult = hash2.computeBytes(v)
//         hash.initialize()
//         hash2.initialize()
//         @Expect(hash.state,hash2.state)
//         // if(h1.toString() != h2.toString()){
//         //     println("i:"+i.toString())
//         // }
//         // @Expect(h1,h2)
//     }
// }
