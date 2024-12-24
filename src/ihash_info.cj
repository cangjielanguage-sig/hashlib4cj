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
    prop key_len: Int32
}

public interface IHMAC <: IWithKey & ICrypto {}

public interface IHMACBuildIn <: IHMAC & ICryptoBuildIn {}

public interface IHMACNotBuildIn <: IHMAC & ICryptoNotBuildIn {}

public interface IHashWithKey <: IHash & IWithKey {
    
}

public interface IFashHash32 {
    func computeByteFast(data: Byte): Int32
    func computeBoolFast(data: Bool): Int32
    func computeRuneFast(data: Rune): Int32
    func computeStringUTF8Fast(data: String): Int32

    func computeInt16Fast(data: Int16): Int32
    func computeUInt16Fast(data: UInt16): Int32
    func computeInt32Fast(data: Int32): Int32
    func computeUInt32Fast(data: UInt32): Int32
    func computeInt64Fast(data: Int64): Int32
    func computeUInt64Fast(data: UInt64): Int32

    func computeFloat32Fast(data: Float32): Int32
    func computeFloat64Fast(data: Float64): Int32
}
