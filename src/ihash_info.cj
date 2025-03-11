package hashlib4cj

public interface IBlockHash {}

public interface INonBlockHash {}

public interface IChecksum {}

public interface IHash32 <: IHash {}

public interface IHash128 <: IHash {}

public interface IHash64 <: IHash {}

public interface ICrypto <: IHash & IBlockHash {}

public interface ICryptoBuildIn <: ICrypto {}

public interface ICryptoNotBuildIn <: ICrypto {}

public interface IWithKey {
    mut prop Key: Array<Byte>
    prop keyLength: ?Int
}

public interface IHMAC <: IWithKey & ICrypto {}

public interface IHMACBuildIn <: IHMAC & ICryptoBuildIn {}

public interface IHMACNotBuildIn <: IHMAC & ICryptoNotBuildIn {}

public interface IHashWithKey <: IHash & IWithKey {}

public interface IFastHash32 {
    // 基本类型哈希
    func computeByteFast(data: UInt8): Int32
    func computeRuneFast(data: Rune): Int32
    func computeInt16Fast(data: Int16): Int32
    func computeUInt16Fast(data: UInt16): Int32
    func computeInt32Fast(data: Int32): Int32
    func computeUInt32Fast(data: UInt32): Int32
    func computeInt64Fast(data: Int64): Int32
    func computeUInt64Fast(data: UInt64): Int32
    func computeFloat32Fast(data: Float32): Int32
    func computeFloat64Fast(data: Float64): Int32
    
    func computeStringFast(data: String): Int32
    
    func computeBytesFast(data: Array<UInt8>): Int32
    func computeRunesFast(data: Array<Rune>): Int32
    func computeInt16sFast(data: Array<Int16>): Int32
    func computeUInt16sFast(data: Array<UInt16>): Int32
    func computeInt32sFast(data: Array<Int32>): Int32
    func computeUInt32sFast(data: Array<UInt32>): Int32
    func computeInt64sFast(data: Array<Int64>): Int32
    func computeUInt64sFast(data: Array<UInt64>): Int32
    func computeFloat32sFast(data: Array<Float32>): Int32
    func computeFloat64sFast(data: Array<Float64>): Int32
}
