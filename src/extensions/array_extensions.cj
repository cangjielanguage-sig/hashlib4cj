package hashlib4cj.extensions

public interface ArrayExtensions<T> {
    func subArray(begin: Int64, length: Int64): Array<T>
}

extend<T> Array<T> <: ArrayExtensions<T> {
    public func subArray(begin: Int64, length: Int64): Array<T> {
        if (begin < 0) {
            throw IndexOutOfBoundsException("begin index :${begin} must be non-negative")
        }

        if (length < 0) {
            throw IndexOutOfBoundsException("length :${length} must be non-negative")
        }

        if (begin + length > this.size) {
            throw IndexOutOfBoundsException("end index :${begin + length} is greater than array length: ${this.size}")
        }
        let arr = Array<T>(length, repeat: this[0])
        this.copyTo(arr, begin, 0,length)
        return arr
    }
}
