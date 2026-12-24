extension Path {
    init?(member: JSON) {
        guard let text = Swift.String(member as JSON?) else { return nil }
        do throws(Path.Error) {
            try self.init(validating: text)
        } catch {
            return nil
        }
    }
}
