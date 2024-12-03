package hashlib4cj

import hashlib4cj.toolkit.BitConverter

main(): Int64 {
    println("test")
    println(BitConverter.GetBytes(r'a'))
    let k: Int32 = 1323
    println(BitConverter.GetBytes(k))
    return 0
}
