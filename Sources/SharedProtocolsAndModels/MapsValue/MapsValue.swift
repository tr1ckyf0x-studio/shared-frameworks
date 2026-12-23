// Created by Dmitry Stavitsky on 29/07/23

public protocol MapsValue<Input, Output> {
    associatedtype Input
    associatedtype Output

    /// Converts one type into another.
    /// - Parameter object: the value to convert.
    /// - Returns: the converted value.
    func mapValue(from object: Input?) -> Output
}
