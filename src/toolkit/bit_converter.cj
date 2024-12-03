package hashlib4cj.toolkit

public class BitConverter {
    public func GetByte(value: Bool): Array<Byte> {
        if (value) {
            return Array<Byte>([1])
        } else {
            return Array<Byte>([0])
        }
    }
    public func GetByte(value: Int32): Array<Byte> {
         //TODO 需要使用高效的类型转换
        let array = Array<Byte>(Int64(sizeOf<Int32>())) {i => 0}
        return Array<Byte>([0])
    }
}
