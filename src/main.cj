package hashlib4cj

import hashlib4cj.toolkit.BitConverter

main(): Int64 {
    println("test")
    // println(BitConverter.ConvertUInt8sToBytes(Array<UInt8>([12,1,23,4])))
    // println(BitConverter.ConvertUInt16sToBytes(Array<UInt16>([12,1,23,4])))
    // println(BitConverter.GetBytes(r'a'))
    // let k:Int16 = 12
    
    println(BitConverter.ConvertToBytes(Array<UInt16>([12,1,23,4])))
    return 0
}
