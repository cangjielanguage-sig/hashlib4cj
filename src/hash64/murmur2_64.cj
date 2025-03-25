package hashlib4cj.hash64

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class Murmur2_64 <: MultipleTransformNonBlock & IHash64 & IHashWithKey {
    protected let KEY: UInt32 = 0xC58F1A7B
    protected let M: UInt64 = 0xC6A4A7935BD1E995
    protected let R: Int = 47

    private var _key: UInt32 = KEY
    private var _workingKey: ?UInt32 = None

    public init() {
        super(8, 8)
    }

    public override func initialize() {
        _workingKey = _key
        super.initialize()
    }

    @OverflowWrapping
    protected override func computeAggregatedBytes(a_data: Array<Byte>): HashResult {
        var length = a_data.size

        if (length == 0) {
            return HashResult(UInt64(0))
        }

        var h = UInt64(_workingKey.getOrThrow()) ^ UInt64(length)
        var current_index = 0

        while (length >= 8) {
            let k = UInt64(a_data[current_index]) | (UInt64(a_data[current_index + 1]) << 8) | 
                   (UInt64(a_data[current_index + 2]) << 16) | (UInt64(a_data[current_index + 3]) << 24) |
                   (UInt64(a_data[current_index + 4]) << 32) | (UInt64(a_data[current_index + 5]) << 40) |
                   (UInt64(a_data[current_index + 6]) << 48) | (UInt64(a_data[current_index + 7]) << 56)

            var k2 = k * M
            k2 = k ^ (k >> R)
            k2 = k * M

            h = h ^ k2
            h = h * M

            current_index += 8
            length -= 8
        }

        match(length) {
            case 7=>
                h = h ^ ((UInt64(a_data[current_index]) << 48) | (UInt64(a_data[current_index + 1]) << 40) |
                         (UInt64(a_data[current_index + 2]) << 32) | (UInt64(a_data[current_index + 3]) << 24) |
                         (UInt64(a_data[current_index + 4]) << 16) | (UInt64(a_data[current_index + 5]) << 8) |
                         UInt64(a_data[current_index + 6]))
                h = h * M
                current_index += 7
            case 6 =>
                h = h ^ ((UInt64(a_data[current_index]) << 40) | (UInt64(a_data[current_index + 1]) << 32) |
                         (UInt64(a_data[current_index + 2]) << 24) | (UInt64(a_data[current_index + 3]) << 16) |
                         (UInt64(a_data[current_index + 4]) << 8) | UInt64(a_data[current_index + 5]))
                h = h * M
                current_index += 6
            case 5 =>
                h = h ^ ((UInt64(a_data[current_index]) << 32) | (UInt64(a_data[current_index + 1]) << 24) |
                         (UInt64(a_data[current_index + 2]) << 16) | (UInt64(a_data[current_index + 3]) << 8) |
                         UInt64(a_data[current_index + 4]))
                h = h * M
                current_index += 5
            case 4 =>
                h = h ^ ((UInt64(a_data[current_index]) << 24) | (UInt64(a_data[current_index + 1]) << 16) |
                         (UInt64(a_data[current_index + 2]) << 8) | UInt64(a_data[current_index + 3]))
                h = h * M
                current_index += 4
            case 3 =>
                h = h ^ ((UInt64(a_data[current_index]) << 16) | (UInt64(a_data[current_index + 1]) << 8) |
                         UInt64(a_data[current_index + 2]))
                h = h * M
                current_index += 3
            case 2 =>
                h = h ^ ((UInt64(a_data[current_index]) << 8) | UInt64(a_data[current_index + 1]))
                h = h * M
                current_index += 2
            case 1 =>
                h = h ^ UInt64(a_data[current_index])
                h = h * M
                current_index += 1
            case _ => ()
        
        }

        h = h ^ (h >> R)
        h = h * M
        h = h ^ (h >> R)

        return HashResult(h)
    }

    public mut prop Key: Array<Byte> {
        get() {
            return getBytes(_key)
        }
        set(value) {
            _key = convertBytesToUInt32(value)
        }
    }

    public prop keyLength: ?Int {
        get() {
            return 4
        }
    }
}