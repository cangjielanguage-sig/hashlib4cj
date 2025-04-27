package hashlib4cj.toolkit

public class ValueRestorer<T> <: Resource {
    var _isClosed: Bool = false
    var originValue: T
    var valueSetter: (value: T) -> Unit

    public func isClosed(): Bool {
        _isClosed
    }

    public func close(): Unit {
        valueSetter(originValue)
        _isClosed = true
    }

    public init(valueSetter: (value: T) -> Unit, originValue: T, tempValue: T) {
        this.valueSetter = valueSetter
        this.originValue = originValue
        valueSetter(tempValue)
        _isClosed = false
    }
}
