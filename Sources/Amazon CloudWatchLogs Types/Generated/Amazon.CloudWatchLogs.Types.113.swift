import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricFilter: Hashable, Sendable, JSON.Coded {
        @Named("filterName")
        public var filterName: String?
        @Named("filterPattern")
        public var filterPattern: String?
        @Named("metricTransformations")
        public var metricTransformations: [Amazon.CloudWatchLogs.MetricTransformation]?
        @Named("creationTime")
        public var creationTime: Int64?
        @Named("logGroupName")
        public var logGroupName: String?
        @Named("applyOnTransformedLogs")
        public var applyOnTransformedLogs: Bool?
        @Named("fieldSelectionCriteria")
        public var fieldSelectionCriteria: String?
        @Named("emitSystemFieldDimensions")
        public var emitSystemFieldDimensions: [String]?

        public init(
            filterName: String? = nil,
            filterPattern: String? = nil,
            metricTransformations: [Amazon.CloudWatchLogs.MetricTransformation]? = nil,
            creationTime: Int64? = nil,
            logGroupName: String? = nil,
            applyOnTransformedLogs: Bool? = nil,
            fieldSelectionCriteria: String? = nil,
            emitSystemFieldDimensions: [String]? = nil
        ) {
            self.filterName = filterName
            self.filterPattern = filterPattern
            self.metricTransformations = metricTransformations
            self.creationTime = creationTime
            self.logGroupName = logGroupName
            self.applyOnTransformedLogs = applyOnTransformedLogs
            self.fieldSelectionCriteria = fieldSelectionCriteria
            self.emitSystemFieldDimensions = emitSystemFieldDimensions
        }
    }
}
