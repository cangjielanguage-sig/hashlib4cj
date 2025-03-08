package hashlib4cj.toolkit

public struct ArraySegment<T> <: Iterable<T> {
    public var _array: Array<T>
    private var _offset: Int64
    private var _size: Int64

    public prop size: Int64 {
        get() {
            _size
        }
    }

    public prop offset: Int64 {
        get() {
            _offset
        }
    }

    public prop array: Array<T> {
        get() {
            _array
        }
    }

    public init(array: Array<T>, offset: Int64, size: Int64) {
        if (offset < 0) {
            throw Exception("ArgumentOutOfRange_NeedNonNegNum");
        }

        if (size < 0) {
            throw Exception("ArgumentOutOfRange_NeedNonNegNum");
        }

        if (array.size - offset < size) {
            throw Exception("Argument_InvalidOffLen");
        }
        this._array = array
        this._offset = offset
        this._size = size
    }

    public init(array: Array<T>) {
        this(array, 0, array.size)
    }

    public operator func [](index: Int64): T {
        if (index < 0 || index >= _size) {
            throw Exception("ArrayIndexOutOfBounds")
        }
        return _array[_offset + index]
    }

    public operator func [](range: Range<Int64>): Array<T> {
        return _array[range.start + _offset..range.end + _offset]
    }

    public func iterator(): Iterator<T> {
        _array.iterator().skip(_offset).take(_size)
    }
}
