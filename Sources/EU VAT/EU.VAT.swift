public import EU

extension EU {
    /// Value added tax, as Council Directive 2006/112/EC sets it out for the member states.
    public enum VAT {}
}

@available(*, deprecated, renamed: "EU.VAT")
public typealias VAT = EU.VAT
