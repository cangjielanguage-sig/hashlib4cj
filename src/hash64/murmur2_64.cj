package hashlib4cj.hash64

import hashlib4cj.*
import hashlib4cj.toolkit.*

public class Murmur2_64 <: MultipleTransformNonBlock & IHash64 & IHashWithKey {
    protected let KEY: UInt32 = 0xC58F1A7B
    protected let M: UInt64 = 0xC6A4A7935BD1E995
    protected let R: Int = 47

    private var _key: UInt32 = KEY
    private var workingKey: ?UInt32 = None

    public init() {
        super(8, 8)
    }

    public override func initialize() {
        workingKey = _key
        super.initialize()
    }

    @OverflowWrapping
    protected override func computeAggregatedBytes(data: Array<Byte>): HashResult {
        var length = data.size

        if (length == 0) {
            return HashResult(UInt64(0))
        }

        var h = UInt64(workingKey.getOrThrow()) ^ UInt64(length)
        var currentIndex = 0

        while (length >= 8) {
            let k = UInt64(data[currentIndex]) | (UInt64(data[currentIndex + 1]) << 8) | 
                   (UInt64(data[currentIndex + 2]) << 16) | (UInt64(data[currentIndex + 3]) << 24) |
                   (UInt64(data[currentIndex + 4]) << 32) | (UInt64(data[currentIndex + 5]) << 40) |
                   (UInt64(data[currentIndex + 6]) << 48) | (UInt64(data[currentIndex + 7]) << 56)

            var k2 = k * M
            k2 = k ^ (k >> R)
            k2 = k * M

            h = h ^ k2
            h = h * M

            currentIndex += 8
            length -= 8
        }

        match(length) {
            case 7=>
                h = h ^ ((UInt64(data[currentIndex]) << 48) | (UInt64(data[currentIndex + 1]) << 40) |
                         (UInt64(data[currentIndex + 2]) << 32) | (UInt64(data[currentIndex + 3]) << 24) |
                         (UInt64(data[currentIndex + 4]) << 16) | (UInt64(data[currentIndex + 5]) << 8) |
                         UInt64(data[currentIndex + 6]))
                h = h * M
                currentIndex += 7
            case 6 =>
                h = h ^ ((UInt64(data[currentIndex]) << 40) | (UInt64(data[currentIndex + 1]) << 32) |
                         (UInt64(data[currentIndex + 2]) << 24) | (UInt64(data[currentIndex + 3]) << 16) |
                         (UInt64(data[currentIndex + 4]) << 8) | UInt64(data[currentIndex + 5]))
                h = h * M
                currentIndex += 6
            case 5 =>
                h = h ^ ((UInt64(data[currentIndex]) << 32) | (UInt64(data[currentIndex + 1]) << 24) |
                         (UInt64(data[currentIndex + 2]) << 16) | (UInt64(data[currentIndex + 3]) << 8) |
                         UInt64(data[currentIndex + 4]))
                h = h * M
                currentIndex += 5
            case 4 =>
                h = h ^ ((UInt64(data[currentIndex]) << 24) | (UInt64(data[currentIndex + 1]) << 16) |
                         (UInt64(data[currentIndex + 2]) << 8) | UInt64(data[currentIndex + 3]))
                h = h * M
                currentIndex += 4
            case 3 =>
                h = h ^ ((UInt64(data[currentIndex]) << 16) | (UInt64(data[currentIndex + 1]) << 8) |
                         UInt64(data[currentIndex + 2]))
                h = h * M
                currentIndex += 3
            case 2 =>
                h = h ^ ((UInt64(data[currentIndex]) << 8) | UInt64(data[currentIndex + 1]))
                h = h * M
                currentIndex += 2
            case 1 =>
                h = h ^ UInt64(data[currentIndex])
                h = h * M
                currentIndex += 1
            case _ => ()
        
        }

        h = h ^ (h >> R)
        h = h * M
        h = h ^ (h >> R)

        return HashResult(h)
    }

    public mut prop key: Array<Byte> {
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