public import Amazon_CloudWatchLogs_Types
public import Async_Sequence
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
import JSON

extension AmazonCloudWatchLogsContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            func associateKmsKey(_ request: AmazonCloudWatchLogsContracts.API.Request.AssociateKmsKey) async throws(Amazon.CloudWatchLogs.Failure)
            func associateSourceToS3TableIntegration(
                _ request: AmazonCloudWatchLogsContracts.API.Request.AssociateSourceToS3TableIntegration
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.AssociateSourceToS3TableIntegrationResponse
            func cancelExportTask(_ request: AmazonCloudWatchLogsContracts.API.Request.CancelExportTask) async throws(Amazon.CloudWatchLogs.Failure)
            func cancelImportTask(_ request: AmazonCloudWatchLogsContracts.API.Request.CancelImportTask) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.CancelImportTaskResponse
            func createDelivery(_ request: AmazonCloudWatchLogsContracts.API.Request.CreateDelivery) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.CreateDeliveryResponse
            func createExportTask(_ request: AmazonCloudWatchLogsContracts.API.Request.CreateExportTask) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.CreateExportTaskResponse
            func createImportTask(_ request: AmazonCloudWatchLogsContracts.API.Request.CreateImportTask) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.CreateImportTaskResponse
            func createLogAnomalyDetector(
                _ request: AmazonCloudWatchLogsContracts.API.Request.CreateLogAnomalyDetector
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.CreateLogAnomalyDetectorResponse
            func createLogGroup(_ request: AmazonCloudWatchLogsContracts.API.Request.CreateLogGroup) async throws(Amazon.CloudWatchLogs.Failure)
            func createLogStream(_ request: AmazonCloudWatchLogsContracts.API.Request.CreateLogStream) async throws(Amazon.CloudWatchLogs.Failure)
            func createLookupTable(
                _ request: AmazonCloudWatchLogsContracts.API.Request.CreateLookupTable
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.CreateLookupTableResponse
            func createScheduledQuery(
                _ request: AmazonCloudWatchLogsContracts.API.Request.CreateScheduledQuery
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.CreateScheduledQueryResponse
            func deleteAccountPolicy(
                _ request: AmazonCloudWatchLogsContracts.API.Request.DeleteAccountPolicy
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DeleteAccountPolicyResponse
            func deleteDataProtectionPolicy(_ request: AmazonCloudWatchLogsContracts.API.Request.DeleteDataProtectionPolicy) async throws(Amazon.CloudWatchLogs.Failure)
            func deleteDelivery(_ request: AmazonCloudWatchLogsContracts.API.Request.DeleteDelivery) async throws(Amazon.CloudWatchLogs.Failure)
            func deleteDeliveryDestination(_ request: AmazonCloudWatchLogsContracts.API.Request.DeleteDeliveryDestination) async throws(Amazon.CloudWatchLogs.Failure)
            func deleteDeliveryDestinationPolicy(_ request: AmazonCloudWatchLogsContracts.API.Request.DeleteDeliveryDestinationPolicy) async throws(Amazon.CloudWatchLogs.Failure)
            func deleteDeliverySource(_ request: AmazonCloudWatchLogsContracts.API.Request.DeleteDeliverySource) async throws(Amazon.CloudWatchLogs.Failure)
            func deleteDestination(_ request: AmazonCloudWatchLogsContracts.API.Request.DeleteDestination) async throws(Amazon.CloudWatchLogs.Failure)
            func deleteIndexPolicy(_ request: AmazonCloudWatchLogsContracts.API.Request.DeleteIndexPolicy) async throws(Amazon.CloudWatchLogs.Failure)
            func deleteIntegration(_ request: AmazonCloudWatchLogsContracts.API.Request.DeleteIntegration) async throws(Amazon.CloudWatchLogs.Failure)
            func deleteLogAnomalyDetector(_ request: AmazonCloudWatchLogsContracts.API.Request.DeleteLogAnomalyDetector) async throws(Amazon.CloudWatchLogs.Failure)
            func deleteLogGroup(_ request: AmazonCloudWatchLogsContracts.API.Request.DeleteLogGroup) async throws(Amazon.CloudWatchLogs.Failure)
            func deleteLogStream(_ request: AmazonCloudWatchLogsContracts.API.Request.DeleteLogStream) async throws(Amazon.CloudWatchLogs.Failure)
            func deleteLookupTable(_ request: AmazonCloudWatchLogsContracts.API.Request.DeleteLookupTable) async throws(Amazon.CloudWatchLogs.Failure)
            func deleteMetricFilter(_ request: AmazonCloudWatchLogsContracts.API.Request.DeleteMetricFilter) async throws(Amazon.CloudWatchLogs.Failure)
            func deleteQueryDefinition(
                _ request: AmazonCloudWatchLogsContracts.API.Request.DeleteQueryDefinition
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DeleteQueryDefinitionResponse
            func deleteResourcePolicy(_ request: AmazonCloudWatchLogsContracts.API.Request.DeleteResourcePolicy) async throws(Amazon.CloudWatchLogs.Failure)
            func deleteRetentionPolicy(_ request: AmazonCloudWatchLogsContracts.API.Request.DeleteRetentionPolicy) async throws(Amazon.CloudWatchLogs.Failure)
            func deleteScheduledQuery(_ request: AmazonCloudWatchLogsContracts.API.Request.DeleteScheduledQuery) async throws(Amazon.CloudWatchLogs.Failure)
            func deleteSubscriptionFilter(_ request: AmazonCloudWatchLogsContracts.API.Request.DeleteSubscriptionFilter) async throws(Amazon.CloudWatchLogs.Failure)
            func deleteSyslogConfiguration(_ request: AmazonCloudWatchLogsContracts.API.Request.DeleteSyslogConfiguration) async throws(Amazon.CloudWatchLogs.Failure)
            func deleteTransformer(_ request: AmazonCloudWatchLogsContracts.API.Request.DeleteTransformer) async throws(Amazon.CloudWatchLogs.Failure)
            func describeAccountPolicies(
                _ request: AmazonCloudWatchLogsContracts.API.Request.DescribeAccountPolicies
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeAccountPoliciesResponse
            func describeConfigurationTemplates(
                _ request: AmazonCloudWatchLogsContracts.API.Request.DescribeConfigurationTemplates
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeConfigurationTemplatesResponse
            func describeDeliveries(
                _ request: AmazonCloudWatchLogsContracts.API.Request.DescribeDeliveries
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeDeliveriesResponse
            func describeDeliveryDestinations(
                _ request: AmazonCloudWatchLogsContracts.API.Request.DescribeDeliveryDestinations
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeDeliveryDestinationsResponse
            func describeDeliverySources(
                _ request: AmazonCloudWatchLogsContracts.API.Request.DescribeDeliverySources
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeDeliverySourcesResponse
            func describeDestinations(
                _ request: AmazonCloudWatchLogsContracts.API.Request.DescribeDestinations
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeDestinationsResponse
            func describeExportTasks(
                _ request: AmazonCloudWatchLogsContracts.API.Request.DescribeExportTasks
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeExportTasksResponse
            func describeFieldIndexes(
                _ request: AmazonCloudWatchLogsContracts.API.Request.DescribeFieldIndexes
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeFieldIndexesResponse
            func describeImportTaskBatches(
                _ request: AmazonCloudWatchLogsContracts.API.Request.DescribeImportTaskBatches
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeImportTaskBatchesResponse
            func describeImportTasks(
                _ request: AmazonCloudWatchLogsContracts.API.Request.DescribeImportTasks
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeImportTasksResponse
            func describeIndexPolicies(
                _ request: AmazonCloudWatchLogsContracts.API.Request.DescribeIndexPolicies
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeIndexPoliciesResponse
            func describeLogGroups(
                _ request: AmazonCloudWatchLogsContracts.API.Request.DescribeLogGroups
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeLogGroupsResponse
            func describeLogStreams(
                _ request: AmazonCloudWatchLogsContracts.API.Request.DescribeLogStreams
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeLogStreamsResponse
            func describeLookupTables(
                _ request: AmazonCloudWatchLogsContracts.API.Request.DescribeLookupTables
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeLookupTablesResponse
            func describeMetricFilters(
                _ request: AmazonCloudWatchLogsContracts.API.Request.DescribeMetricFilters
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeMetricFiltersResponse
            func describeQueries(_ request: AmazonCloudWatchLogsContracts.API.Request.DescribeQueries) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeQueriesResponse
            func describeQueryDefinitions(
                _ request: AmazonCloudWatchLogsContracts.API.Request.DescribeQueryDefinitions
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeQueryDefinitionsResponse
            func describeResourcePolicies(
                _ request: AmazonCloudWatchLogsContracts.API.Request.DescribeResourcePolicies
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeResourcePoliciesResponse
            func describeSubscriptionFilters(
                _ request: AmazonCloudWatchLogsContracts.API.Request.DescribeSubscriptionFilters
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeSubscriptionFiltersResponse
            func disassociateKmsKey(_ request: AmazonCloudWatchLogsContracts.API.Request.DisassociateKmsKey) async throws(Amazon.CloudWatchLogs.Failure)
            func disassociateSourceFromS3TableIntegration(
                _ request: AmazonCloudWatchLogsContracts.API.Request.DisassociateSourceFromS3TableIntegration
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DisassociateSourceFromS3TableIntegrationResponse
            func filterLogEvents(_ request: AmazonCloudWatchLogsContracts.API.Request.FilterLogEvents) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.FilterLogEventsResponse
            func getDataProtectionPolicy(
                _ request: AmazonCloudWatchLogsContracts.API.Request.GetDataProtectionPolicy
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetDataProtectionPolicyResponse
            func getDelivery(_ request: AmazonCloudWatchLogsContracts.API.Request.GetDelivery) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetDeliveryResponse
            func getDeliveryDestination(
                _ request: AmazonCloudWatchLogsContracts.API.Request.GetDeliveryDestination
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetDeliveryDestinationResponse
            func getDeliveryDestinationPolicy(
                _ request: AmazonCloudWatchLogsContracts.API.Request.GetDeliveryDestinationPolicy
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetDeliveryDestinationPolicyResponse
            func getDeliverySource(
                _ request: AmazonCloudWatchLogsContracts.API.Request.GetDeliverySource
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetDeliverySourceResponse
            func getIntegration(_ request: AmazonCloudWatchLogsContracts.API.Request.GetIntegration) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetIntegrationResponse
            func getLogAnomalyDetector(
                _ request: AmazonCloudWatchLogsContracts.API.Request.GetLogAnomalyDetector
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetLogAnomalyDetectorResponse
            func getLogEvents(_ request: AmazonCloudWatchLogsContracts.API.Request.GetLogEvents) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetLogEventsResponse
            func getLogFields(_ request: AmazonCloudWatchLogsContracts.API.Request.GetLogFields) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetLogFieldsResponse
            func getLogGroupFields(
                _ request: AmazonCloudWatchLogsContracts.API.Request.GetLogGroupFields
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetLogGroupFieldsResponse
            func getLogObject(
                _ request: AmazonCloudWatchLogsContracts.API.Request.GetLogObject
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Async.Sequence.Witness<Amazon.CloudWatchLogs.GetLogObjectResponseStream, Amazon.CloudWatchLogs.Failure>
            func getLogRecord(_ request: AmazonCloudWatchLogsContracts.API.Request.GetLogRecord) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetLogRecordResponse
            func getLookupTable(_ request: AmazonCloudWatchLogsContracts.API.Request.GetLookupTable) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetLookupTableResponse
            func getQueryResults(_ request: AmazonCloudWatchLogsContracts.API.Request.GetQueryResults) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetQueryResultsResponse
            func getScheduledQuery(
                _ request: AmazonCloudWatchLogsContracts.API.Request.GetScheduledQuery
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetScheduledQueryResponse
            func getScheduledQueryHistory(
                _ request: AmazonCloudWatchLogsContracts.API.Request.GetScheduledQueryHistory
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetScheduledQueryHistoryResponse
            func getStorageTierPolicy(
                _ request: AmazonCloudWatchLogsContracts.API.Request.GetStorageTierPolicy
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetStorageTierPolicyResponse
            func getTransformer(_ request: AmazonCloudWatchLogsContracts.API.Request.GetTransformer) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetTransformerResponse
            func listAggregateLogGroupSummaries(
                _ request: AmazonCloudWatchLogsContracts.API.Request.ListAggregateLogGroupSummaries
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.ListAggregateLogGroupSummariesResponse
            func listAnomalies(_ request: AmazonCloudWatchLogsContracts.API.Request.ListAnomalies) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.ListAnomaliesResponse
            func listIntegrations(_ request: AmazonCloudWatchLogsContracts.API.Request.ListIntegrations) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.ListIntegrationsResponse
            func listLogAnomalyDetectors(
                _ request: AmazonCloudWatchLogsContracts.API.Request.ListLogAnomalyDetectors
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.ListLogAnomalyDetectorsResponse
            func listLogGroups(_ request: AmazonCloudWatchLogsContracts.API.Request.ListLogGroups) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.ListLogGroupsResponse
            func listLogGroupsForQuery(
                _ request: AmazonCloudWatchLogsContracts.API.Request.ListLogGroupsForQuery
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.ListLogGroupsForQueryResponse
            func listScheduledQueries(
                _ request: AmazonCloudWatchLogsContracts.API.Request.ListScheduledQueries
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.ListScheduledQueriesResponse
            func listSourcesForS3TableIntegration(
                _ request: AmazonCloudWatchLogsContracts.API.Request.ListSourcesForS3TableIntegration
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.ListSourcesForS3TableIntegrationResponse
            func listSyslogConfigurations(
                _ request: AmazonCloudWatchLogsContracts.API.Request.ListSyslogConfigurations
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.ListSyslogConfigurationsResponse
            func listTagsForResource(
                _ request: AmazonCloudWatchLogsContracts.API.Request.ListTagsForResource
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.ListTagsForResourceResponse
            func listTagsLogGroup(_ request: AmazonCloudWatchLogsContracts.API.Request.ListTagsLogGroup) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.ListTagsLogGroupResponse
            func putAccountPolicy(_ request: AmazonCloudWatchLogsContracts.API.Request.PutAccountPolicy) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutAccountPolicyResponse
            func putBearerTokenAuthentication(_ request: AmazonCloudWatchLogsContracts.API.Request.PutBearerTokenAuthentication) async throws(Amazon.CloudWatchLogs.Failure)
            func putDataProtectionPolicy(
                _ request: AmazonCloudWatchLogsContracts.API.Request.PutDataProtectionPolicy
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutDataProtectionPolicyResponse
            func putDeliveryDestination(
                _ request: AmazonCloudWatchLogsContracts.API.Request.PutDeliveryDestination
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutDeliveryDestinationResponse
            func putDeliveryDestinationPolicy(
                _ request: AmazonCloudWatchLogsContracts.API.Request.PutDeliveryDestinationPolicy
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutDeliveryDestinationPolicyResponse
            func putDeliverySource(
                _ request: AmazonCloudWatchLogsContracts.API.Request.PutDeliverySource
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutDeliverySourceResponse
            func putDestination(_ request: AmazonCloudWatchLogsContracts.API.Request.PutDestination) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutDestinationResponse
            func putDestinationPolicy(_ request: AmazonCloudWatchLogsContracts.API.Request.PutDestinationPolicy) async throws(Amazon.CloudWatchLogs.Failure)
            func putIndexPolicy(_ request: AmazonCloudWatchLogsContracts.API.Request.PutIndexPolicy) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutIndexPolicyResponse
            func putIntegration(_ request: AmazonCloudWatchLogsContracts.API.Request.PutIntegration) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutIntegrationResponse
            func putLogEvents(_ request: AmazonCloudWatchLogsContracts.API.Request.PutLogEvents) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutLogEventsResponse
            func putLogGroupDeletionProtection(_ request: AmazonCloudWatchLogsContracts.API.Request.PutLogGroupDeletionProtection) async throws(Amazon.CloudWatchLogs.Failure)
            func putMetricFilter(_ request: AmazonCloudWatchLogsContracts.API.Request.PutMetricFilter) async throws(Amazon.CloudWatchLogs.Failure)
            func putQueryDefinition(
                _ request: AmazonCloudWatchLogsContracts.API.Request.PutQueryDefinition
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutQueryDefinitionResponse
            func putResourcePolicy(
                _ request: AmazonCloudWatchLogsContracts.API.Request.PutResourcePolicy
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutResourcePolicyResponse
            func putRetentionPolicy(_ request: AmazonCloudWatchLogsContracts.API.Request.PutRetentionPolicy) async throws(Amazon.CloudWatchLogs.Failure)
            func putStorageTierPolicy(
                _ request: AmazonCloudWatchLogsContracts.API.Request.PutStorageTierPolicy
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutStorageTierPolicyResponse
            func putSubscriptionFilter(_ request: AmazonCloudWatchLogsContracts.API.Request.PutSubscriptionFilter) async throws(Amazon.CloudWatchLogs.Failure)
            func putSyslogConfiguration(_ request: AmazonCloudWatchLogsContracts.API.Request.PutSyslogConfiguration) async throws(Amazon.CloudWatchLogs.Failure)
            func putTransformer(_ request: AmazonCloudWatchLogsContracts.API.Request.PutTransformer) async throws(Amazon.CloudWatchLogs.Failure)
            func startLiveTail(
                _ request: AmazonCloudWatchLogsContracts.API.Request.StartLiveTail
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Async.Sequence.Witness<Amazon.CloudWatchLogs.StartLiveTailResponseStream, Amazon.CloudWatchLogs.Failure>
            func startQuery(_ request: AmazonCloudWatchLogsContracts.API.Request.StartQuery) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.StartQueryResponse
            func stopQuery(_ request: AmazonCloudWatchLogsContracts.API.Request.StopQuery) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.StopQueryResponse
            func tagLogGroup(_ request: AmazonCloudWatchLogsContracts.API.Request.TagLogGroup) async throws(Amazon.CloudWatchLogs.Failure)
            func tagResource(_ request: AmazonCloudWatchLogsContracts.API.Request.TagResource) async throws(Amazon.CloudWatchLogs.Failure)
            func testMetricFilter(_ request: AmazonCloudWatchLogsContracts.API.Request.TestMetricFilter) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.TestMetricFilterResponse
            func testTransformer(_ request: AmazonCloudWatchLogsContracts.API.Request.TestTransformer) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.TestTransformerResponse
            func untagLogGroup(_ request: AmazonCloudWatchLogsContracts.API.Request.UntagLogGroup) async throws(Amazon.CloudWatchLogs.Failure)
            func untagResource(_ request: AmazonCloudWatchLogsContracts.API.Request.UntagResource) async throws(Amazon.CloudWatchLogs.Failure)
            func updateAnomaly(_ request: AmazonCloudWatchLogsContracts.API.Request.UpdateAnomaly) async throws(Amazon.CloudWatchLogs.Failure)
            func updateDeliveryConfiguration(_ request: AmazonCloudWatchLogsContracts.API.Request.UpdateDeliveryConfiguration) async throws(Amazon.CloudWatchLogs.Failure)
            func updateLogAnomalyDetector(_ request: AmazonCloudWatchLogsContracts.API.Request.UpdateLogAnomalyDetector) async throws(Amazon.CloudWatchLogs.Failure)
            func updateLookupTable(
                _ request: AmazonCloudWatchLogsContracts.API.Request.UpdateLookupTable
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.UpdateLookupTableResponse
            func updateScheduledQuery(
                _ request: AmazonCloudWatchLogsContracts.API.Request.UpdateScheduledQuery
            ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.UpdateScheduledQueryResponse
        }
    }
}

extension AmazonCloudWatchLogsContracts.API: HTTP.Interface {}

extension AmazonCloudWatchLogsContracts.API.AssociateKmsKey: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.AssociateKmsKey"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.AssociateKmsKey.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.AssociateSourceToS3TableIntegration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.AssociateSourceToS3TableIntegration"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.AssociateSourceToS3TableIntegration.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.CancelExportTask: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.CancelExportTask"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.CancelExportTask.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.CancelImportTask: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.CancelImportTask"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.CancelImportTask.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.CreateDelivery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.CreateDelivery"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.CreateDelivery.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.CreateExportTask: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.CreateExportTask"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.CreateExportTask.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.CreateImportTask: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.CreateImportTask"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.CreateImportTask.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.CreateLogAnomalyDetector: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.CreateLogAnomalyDetector"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.CreateLogAnomalyDetector.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.CreateLogGroup: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.CreateLogGroup"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.CreateLogGroup.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.CreateLogStream: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.CreateLogStream"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.CreateLogStream.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.CreateLookupTable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.CreateLookupTable"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.CreateLookupTable.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.CreateScheduledQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.CreateScheduledQuery"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.CreateScheduledQuery.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DeleteAccountPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DeleteAccountPolicy"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DeleteAccountPolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DeleteDataProtectionPolicy: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DeleteDataProtectionPolicy"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DeleteDataProtectionPolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DeleteDelivery: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DeleteDelivery"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DeleteDelivery.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DeleteDeliveryDestination: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DeleteDeliveryDestination"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DeleteDeliveryDestination.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DeleteDeliveryDestinationPolicy: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DeleteDeliveryDestinationPolicy"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DeleteDeliveryDestinationPolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DeleteDeliverySource: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DeleteDeliverySource"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DeleteDeliverySource.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DeleteDestination: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DeleteDestination"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DeleteDestination.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DeleteIndexPolicy: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DeleteIndexPolicy"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DeleteIndexPolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DeleteIntegration: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DeleteIntegration"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DeleteIntegration.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DeleteLogAnomalyDetector: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DeleteLogAnomalyDetector"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DeleteLogAnomalyDetector.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DeleteLogGroup: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DeleteLogGroup"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DeleteLogGroup.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DeleteLogStream: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DeleteLogStream"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DeleteLogStream.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DeleteLookupTable: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DeleteLookupTable"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DeleteLookupTable.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DeleteMetricFilter: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DeleteMetricFilter"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DeleteMetricFilter.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DeleteQueryDefinition: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DeleteQueryDefinition"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DeleteQueryDefinition.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DeleteResourcePolicy: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DeleteResourcePolicy"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DeleteResourcePolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DeleteRetentionPolicy: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DeleteRetentionPolicy"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DeleteRetentionPolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DeleteScheduledQuery: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DeleteScheduledQuery"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DeleteScheduledQuery.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DeleteSubscriptionFilter: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DeleteSubscriptionFilter"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DeleteSubscriptionFilter.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DeleteSyslogConfiguration: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DeleteSyslogConfiguration"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DeleteSyslogConfiguration.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DeleteTransformer: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DeleteTransformer"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DeleteTransformer.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DescribeAccountPolicies: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DescribeAccountPolicies"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DescribeAccountPolicies.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DescribeConfigurationTemplates: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DescribeConfigurationTemplates"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DescribeConfigurationTemplates.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DescribeDeliveries: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DescribeDeliveries"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DescribeDeliveries.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DescribeDeliveryDestinations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DescribeDeliveryDestinations"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DescribeDeliveryDestinations.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DescribeDeliverySources: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DescribeDeliverySources"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DescribeDeliverySources.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DescribeDestinations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DescribeDestinations"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DescribeDestinations.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DescribeExportTasks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DescribeExportTasks"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DescribeExportTasks.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DescribeFieldIndexes: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DescribeFieldIndexes"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DescribeFieldIndexes.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DescribeImportTaskBatches: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DescribeImportTaskBatches"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DescribeImportTaskBatches.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DescribeImportTasks: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DescribeImportTasks"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DescribeImportTasks.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DescribeIndexPolicies: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DescribeIndexPolicies"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DescribeIndexPolicies.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DescribeLogGroups: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DescribeLogGroups"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DescribeLogGroups.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DescribeLogStreams: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DescribeLogStreams"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DescribeLogStreams.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DescribeLookupTables: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DescribeLookupTables"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DescribeLookupTables.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DescribeMetricFilters: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DescribeMetricFilters"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DescribeMetricFilters.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DescribeQueries: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DescribeQueries"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DescribeQueries.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DescribeQueryDefinitions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DescribeQueryDefinitions"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DescribeQueryDefinitions.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DescribeResourcePolicies: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DescribeResourcePolicies"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DescribeResourcePolicies.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DescribeSubscriptionFilters: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DescribeSubscriptionFilters"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DescribeSubscriptionFilters.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DisassociateKmsKey: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DisassociateKmsKey"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DisassociateKmsKey.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.DisassociateSourceFromS3TableIntegration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.DisassociateSourceFromS3TableIntegration"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.DisassociateSourceFromS3TableIntegration.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.FilterLogEvents: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.FilterLogEvents"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.FilterLogEvents.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.GetDataProtectionPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.GetDataProtectionPolicy"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.GetDataProtectionPolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.GetDelivery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.GetDelivery"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.GetDelivery.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.GetDeliveryDestination: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.GetDeliveryDestination"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.GetDeliveryDestination.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.GetDeliveryDestinationPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.GetDeliveryDestinationPolicy"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.GetDeliveryDestinationPolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.GetDeliverySource: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.GetDeliverySource"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.GetDeliverySource.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.GetIntegration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.GetIntegration"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.GetIntegration.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.GetLogAnomalyDetector: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.GetLogAnomalyDetector"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.GetLogAnomalyDetector.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.GetLogEvents: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.GetLogEvents"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.GetLogEvents.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.GetLogFields: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.GetLogFields"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.GetLogFields.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.GetLogGroupFields: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.GetLogGroupFields"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.GetLogGroupFields.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.GetLogObject: HTTP.Streaming {
    public typealias Part = Amazon.CloudWatchLogs.GetLogObjectResponseStream

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.GetLogObject"))
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.amazon.eventstream"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.GetLogObject.self, type: "application", subtype: "x-amz-json-1.1")
        HTTP.Target.Prefix("stream-")
    }

    public static var stream: HTTP.Reply.Stream { .init(.messages()) }
}

extension AmazonCloudWatchLogsContracts.API.GetLogRecord: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.GetLogRecord"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.GetLogRecord.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.GetLookupTable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.GetLookupTable"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.GetLookupTable.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.GetQueryResults: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.GetQueryResults"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.GetQueryResults.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.GetScheduledQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.GetScheduledQuery"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.GetScheduledQuery.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.GetScheduledQueryHistory: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.GetScheduledQueryHistory"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.GetScheduledQueryHistory.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.GetStorageTierPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.GetStorageTierPolicy"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.GetStorageTierPolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.GetTransformer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.GetTransformer"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.GetTransformer.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.ListAggregateLogGroupSummaries: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.ListAggregateLogGroupSummaries"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.ListAggregateLogGroupSummaries.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.ListAnomalies: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.ListAnomalies"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.ListAnomalies.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.ListIntegrations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.ListIntegrations"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.ListIntegrations.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.ListLogAnomalyDetectors: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.ListLogAnomalyDetectors"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.ListLogAnomalyDetectors.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.ListLogGroups: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.ListLogGroups"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.ListLogGroups.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.ListLogGroupsForQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.ListLogGroupsForQuery"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.ListLogGroupsForQuery.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.ListScheduledQueries: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.ListScheduledQueries"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.ListScheduledQueries.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.ListSourcesForS3TableIntegration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.ListSourcesForS3TableIntegration"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.ListSourcesForS3TableIntegration.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.ListSyslogConfigurations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.ListSyslogConfigurations"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.ListSyslogConfigurations.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.ListTagsForResource: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.ListTagsForResource"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.ListTagsForResource.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.ListTagsLogGroup: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.ListTagsLogGroup"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.ListTagsLogGroup.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.PutAccountPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.PutAccountPolicy"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.PutAccountPolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.PutBearerTokenAuthentication: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.PutBearerTokenAuthentication"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.PutBearerTokenAuthentication.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.PutDataProtectionPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.PutDataProtectionPolicy"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.PutDataProtectionPolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.PutDeliveryDestination: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.PutDeliveryDestination"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.PutDeliveryDestination.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.PutDeliveryDestinationPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.PutDeliveryDestinationPolicy"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.PutDeliveryDestinationPolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.PutDeliverySource: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.PutDeliverySource"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.PutDeliverySource.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.PutDestination: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.PutDestination"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.PutDestination.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.PutDestinationPolicy: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.PutDestinationPolicy"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.PutDestinationPolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.PutIndexPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.PutIndexPolicy"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.PutIndexPolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.PutIntegration: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.PutIntegration"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.PutIntegration.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.PutLogEvents: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.PutLogEvents"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.PutLogEvents.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.PutLogGroupDeletionProtection: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.PutLogGroupDeletionProtection"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.PutLogGroupDeletionProtection.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.PutMetricFilter: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.PutMetricFilter"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.PutMetricFilter.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.PutQueryDefinition: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.PutQueryDefinition"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.PutQueryDefinition.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.PutResourcePolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.PutResourcePolicy"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.PutResourcePolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.PutRetentionPolicy: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.PutRetentionPolicy"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.PutRetentionPolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.PutStorageTierPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.PutStorageTierPolicy"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.PutStorageTierPolicy.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.PutSubscriptionFilter: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.PutSubscriptionFilter"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.PutSubscriptionFilter.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.PutSyslogConfiguration: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.PutSyslogConfiguration"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.PutSyslogConfiguration.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.PutTransformer: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.PutTransformer"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.PutTransformer.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.StartLiveTail: HTTP.Streaming {
    public typealias Part = Amazon.CloudWatchLogs.StartLiveTailResponseStream

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.StartLiveTail"))
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/vnd.amazon.eventstream"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.StartLiveTail.self, type: "application", subtype: "x-amz-json-1.1")
        HTTP.Target.Prefix("stream-")
    }

    public static var stream: HTTP.Reply.Stream { .init(.messages()) }
}

extension AmazonCloudWatchLogsContracts.API.StartQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.StartQuery"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.StartQuery.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.StopQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.StopQuery"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.StopQuery.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.TagLogGroup: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.TagLogGroup"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.TagLogGroup.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.TagResource: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.TagResource"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.TagResource.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.TestMetricFilter: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.TestMetricFilter"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.TestMetricFilter.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.TestTransformer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.TestTransformer"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.TestTransformer.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.UntagLogGroup: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.UntagLogGroup"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.UntagLogGroup.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.UntagResource: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.UntagResource"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.UntagResource.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.UpdateAnomaly: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.UpdateAnomaly"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.UpdateAnomaly.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.UpdateDeliveryConfiguration: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.UpdateDeliveryConfiguration"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.UpdateDeliveryConfiguration.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.UpdateLogAnomalyDetector: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.UpdateLogAnomalyDetector"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.UpdateLogAnomalyDetector.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.UpdateLookupTable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.UpdateLookupTable"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.UpdateLookupTable.self, type: "application", subtype: "x-amz-json-1.1")
    }
}

extension AmazonCloudWatchLogsContracts.API.UpdateScheduledQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "X-Amz-Target"), .init(unchecked: "Logs_20140328.UpdateScheduledQuery"))
        HTTP.Body.json(AmazonCloudWatchLogsContracts.API.Request.UpdateScheduledQuery.self, type: "application", subtype: "x-amz-json-1.1")
    }
}
