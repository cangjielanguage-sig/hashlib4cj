package hashlib4cj.extensions

public interface ArrayExtensions<T> {
    func subArray(begin: Int64, length: Int64): Array<T>
}
extend <T> Array<T> <: ArrayExtensions<T> {
    public func subArray(begin: Int64, length: Int64): Array<T> {
        let arr = Array<T>(length, repeat: this[0])
        this.copyTo(arr, 0, begin, length)
        return arr
    }
}