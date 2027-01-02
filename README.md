# amazon-cloudwatch-logs

An unofficial interface for the Amazon API. Not affiliated with or endorsed by Amazon.

Amazon's CloudWatch Logs as a typed Swift interface.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/amazon-cloudwatch-logs", branch: "main")`
- `.product(name: "Amazon CloudWatch Logs", package: "amazon-cloudwatch-logs")`
- `.product(name: "Amazon CloudWatch Logs HTTP Client", package: "amazon-cloudwatch-logs")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Amazon CloudWatch Logs Test Support", package: "amazon-cloudwatch-logs")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

`swift run --traits Generator "Amazon CloudWatch Logs Generator" generate` writes the description and the code again, and `coverage` in the place of `generate` lists what is missing.

`Amazon.CloudWatchLogs.client(credential:region:now:over:)` signs each call. `startLiveTail` and `getLogObject` go to the host with the prefix `stream-` by themselves.

## Products

- `Amazon CloudWatch Logs` (library)
- `Amazon CloudWatch Logs HTTP Client` (library)
- `Amazon CloudWatch Logs Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Amazon_CloudWatchLogs_Types

- `Amazon.CloudWatchLogs` (enum)
- `Amazon.CloudWatchLogs.AccountPolicy` (struct)
- `Amazon.CloudWatchLogs.AccountPolicy.PolicyType` (enum)
- `Amazon.CloudWatchLogs.AddKeyEntry` (struct)
- `Amazon.CloudWatchLogs.AddKeys` (struct)
- `Amazon.CloudWatchLogs.AggregateLogGroupSummary` (struct)
- `Amazon.CloudWatchLogs.Alternatives` (struct)
- `Amazon.CloudWatchLogs.Alternatives.Buffer` (typealias)
- `Amazon.CloudWatchLogs.Alternatives.Failure` (typealias)
- `Amazon.CloudWatchLogs.Alternatives.Input` (typealias)
- `Amazon.CloudWatchLogs.Anomaly` (struct)
- `Amazon.CloudWatchLogs.Anomaly.State` (enum)
- `Amazon.CloudWatchLogs.AnomalyDetector` (struct)
- `Amazon.CloudWatchLogs.AnomalyDetector.AnomalyDetectorStatus` (enum)
- `Amazon.CloudWatchLogs.AnomalyDetector.EvaluationFrequency` (enum)
- `Amazon.CloudWatchLogs.ApiKeyAuthentication` (struct)
- `Amazon.CloudWatchLogs.AssociateSourceToS3TableIntegrationResponse` (struct)
- `Amazon.CloudWatchLogs.BearerTokenAuthentication` (struct)
- `Amazon.CloudWatchLogs.CSV` (struct)
- `Amazon.CloudWatchLogs.CancelImportTaskResponse` (struct)
- `Amazon.CloudWatchLogs.CancelImportTaskResponse.ImportStatus` (enum)
- `Amazon.CloudWatchLogs.ConfigurationTemplate` (struct)
- `Amazon.CloudWatchLogs.ConfigurationTemplate.AllowedOutputFormats` (enum)
- `Amazon.CloudWatchLogs.ConfigurationTemplate.DeliveryDestinationType` (enum)
- `Amazon.CloudWatchLogs.ConfigurationTemplateDeliveryConfigValues` (struct)
- `Amazon.CloudWatchLogs.CopyValue` (struct)
- `Amazon.CloudWatchLogs.CopyValueEntry` (struct)
- `Amazon.CloudWatchLogs.CreateDeliveryResponse` (struct)
- `Amazon.CloudWatchLogs.CreateExportTaskResponse` (struct)
- `Amazon.CloudWatchLogs.CreateImportTaskResponse` (struct)
- `Amazon.CloudWatchLogs.CreateLogAnomalyDetectorResponse` (struct)
- `Amazon.CloudWatchLogs.CreateLookupTableResponse` (struct)
- `Amazon.CloudWatchLogs.CreateScheduledQueryResponse` (struct)
- `Amazon.CloudWatchLogs.CreateScheduledQueryResponse.State` (enum)
- `Amazon.CloudWatchLogs.DataSource` (struct)
- `Amazon.CloudWatchLogs.DataSourceFilter` (struct)
- `Amazon.CloudWatchLogs.DateTimeConverter` (struct)
- `Amazon.CloudWatchLogs.DeleteAccountPolicyResponse` (struct)
- `Amazon.CloudWatchLogs.DeleteKeys` (struct)
- `Amazon.CloudWatchLogs.DeleteQueryDefinitionResponse` (struct)
- `Amazon.CloudWatchLogs.Delivery` (struct)
- `Amazon.CloudWatchLogs.Delivery.DeliveryDestinationType` (enum)
- `Amazon.CloudWatchLogs.DeliveryDestination` (struct)
- `Amazon.CloudWatchLogs.DeliveryDestination.DeliveryDestinationType` (enum)
- `Amazon.CloudWatchLogs.DeliveryDestination.OutputFormat` (enum)
- `Amazon.CloudWatchLogs.DeliveryDestinationConfiguration` (struct)
- `Amazon.CloudWatchLogs.DeliverySource` (struct)
- `Amazon.CloudWatchLogs.DeliverySource.Status` (enum)
- `Amazon.CloudWatchLogs.DeliverySourceConfigurationSchema` (struct)
- `Amazon.CloudWatchLogs.DeliverySourceConfigurationSchema.ValueType` (enum)
- `Amazon.CloudWatchLogs.DescribeAccountPoliciesResponse` (struct)
- `Amazon.CloudWatchLogs.DescribeConfigurationTemplatesResponse` (struct)
- `Amazon.CloudWatchLogs.DescribeDeliveriesResponse` (struct)
- `Amazon.CloudWatchLogs.DescribeDeliveryDestinationsResponse` (struct)
- `Amazon.CloudWatchLogs.DescribeDeliverySourcesResponse` (struct)
- `Amazon.CloudWatchLogs.DescribeDestinationsResponse` (struct)
- `Amazon.CloudWatchLogs.DescribeExportTasksResponse` (struct)
- `Amazon.CloudWatchLogs.DescribeFieldIndexesResponse` (struct)
- `Amazon.CloudWatchLogs.DescribeImportTaskBatchesResponse` (struct)
- `Amazon.CloudWatchLogs.DescribeImportTasksResponse` (struct)
- `Amazon.CloudWatchLogs.DescribeIndexPoliciesResponse` (struct)
- `Amazon.CloudWatchLogs.DescribeLogGroupsResponse` (struct)
- `Amazon.CloudWatchLogs.DescribeLogStreamsResponse` (struct)
- `Amazon.CloudWatchLogs.DescribeLookupTablesResponse` (struct)
- `Amazon.CloudWatchLogs.DescribeMetricFiltersResponse` (struct)
- `Amazon.CloudWatchLogs.DescribeQueriesResponse` (struct)
- `Amazon.CloudWatchLogs.DescribeQueryDefinitionsResponse` (struct)
- `Amazon.CloudWatchLogs.DescribeResourcePoliciesResponse` (struct)
- `Amazon.CloudWatchLogs.DescribeSubscriptionFiltersResponse` (struct)
- `Amazon.CloudWatchLogs.Destination` (struct)
- `Amazon.CloudWatchLogs.DestinationConfiguration` (struct)
- `Amazon.CloudWatchLogs.DisassociateSourceFromS3TableIntegrationResponse` (struct)
- `Amazon.CloudWatchLogs.DryRunResult` (struct)
- `Amazon.CloudWatchLogs.Entity` (struct)
- `Amazon.CloudWatchLogs.ExportTask` (struct)
- `Amazon.CloudWatchLogs.ExportTaskExecutionInfo` (struct)
- `Amazon.CloudWatchLogs.ExportTaskStatus` (struct)
- `Amazon.CloudWatchLogs.ExportTaskStatus.Code` (enum)
- `Amazon.CloudWatchLogs.Failure` (enum)
- `Amazon.CloudWatchLogs.Failure.Reason` (struct)
- `Amazon.CloudWatchLogs.Failure.Refusal` (struct)
- `Amazon.CloudWatchLogs.Failure.Refusal.Body` (typealias)
- `Amazon.CloudWatchLogs.Failure.Refusal.Buffer` (typealias)
- `Amazon.CloudWatchLogs.Failure.Refusal.Failure` (typealias)
- `Amazon.CloudWatchLogs.Failure.Refusal.Input` (typealias)
- `Amazon.CloudWatchLogs.Failure.Refusal.Output` (typealias)
- `Amazon.CloudWatchLogs.FieldIndex` (struct)
- `Amazon.CloudWatchLogs.FieldIndex.IndexCategory` (enum)
- `Amazon.CloudWatchLogs.FieldIndex.TypeValue` (enum)
- `Amazon.CloudWatchLogs.FieldsData` (struct)
- `Amazon.CloudWatchLogs.FilterLogEventsResponse` (struct)
- `Amazon.CloudWatchLogs.FilteredLogEvent` (struct)
- `Amazon.CloudWatchLogs.GetDataProtectionPolicyResponse` (struct)
- `Amazon.CloudWatchLogs.GetDeliveryDestinationPolicyResponse` (struct)
- `Amazon.CloudWatchLogs.GetDeliveryDestinationResponse` (struct)
- `Amazon.CloudWatchLogs.GetDeliveryResponse` (struct)
- `Amazon.CloudWatchLogs.GetDeliverySourceResponse` (struct)
- `Amazon.CloudWatchLogs.GetIntegrationResponse` (struct)
- `Amazon.CloudWatchLogs.GetIntegrationResponse.IntegrationStatus` (enum)
- `Amazon.CloudWatchLogs.GetLogAnomalyDetectorResponse` (struct)
- `Amazon.CloudWatchLogs.GetLogAnomalyDetectorResponse.AnomalyDetectorStatus` (enum)
- `Amazon.CloudWatchLogs.GetLogAnomalyDetectorResponse.EvaluationFrequency` (enum)
- `Amazon.CloudWatchLogs.GetLogEventsResponse` (struct)
- `Amazon.CloudWatchLogs.GetLogFieldsResponse` (struct)
- `Amazon.CloudWatchLogs.GetLogGroupFieldsResponse` (struct)
- `Amazon.CloudWatchLogs.GetLogObjectResponseStream` (enum)
- `Amazon.CloudWatchLogs.GetLogRecordResponse` (struct)
- `Amazon.CloudWatchLogs.GetLookupTableResponse` (struct)
- `Amazon.CloudWatchLogs.GetQueryResultsResponse` (struct)
- `Amazon.CloudWatchLogs.GetQueryResultsResponse.QueryLanguage` (enum)
- `Amazon.CloudWatchLogs.GetQueryResultsResponse.Status` (enum)
- `Amazon.CloudWatchLogs.GetScheduledQueryHistoryResponse` (struct)
- `Amazon.CloudWatchLogs.GetScheduledQueryResponse` (struct)
- `Amazon.CloudWatchLogs.GetScheduledQueryResponse.LastExecutionStatus` (enum)
- `Amazon.CloudWatchLogs.GetScheduledQueryResponse.QueryLanguage` (enum)
- `Amazon.CloudWatchLogs.GetScheduledQueryResponse.ScheduleType` (enum)
- `Amazon.CloudWatchLogs.GetScheduledQueryResponse.State` (enum)
- `Amazon.CloudWatchLogs.GetStorageTierPolicyResponse` (struct)
- `Amazon.CloudWatchLogs.GetStorageTierPolicyResponse.StorageTier` (enum)
- `Amazon.CloudWatchLogs.GetTransformerResponse` (struct)
- `Amazon.CloudWatchLogs.Grok` (struct)
- `Amazon.CloudWatchLogs.GroupingIdentifier` (struct)
- `Amazon.CloudWatchLogs.HttpAuthentication` (enum)
- `Amazon.CloudWatchLogs.HttpBasicAuthentication` (struct)
- `Amazon.CloudWatchLogs.Import` (struct)
- `Amazon.CloudWatchLogs.Import.ImportStatus` (enum)
- `Amazon.CloudWatchLogs.ImportBatch` (struct)
- `Amazon.CloudWatchLogs.ImportBatch.Status` (enum)
- `Amazon.CloudWatchLogs.ImportFilter` (struct)
- `Amazon.CloudWatchLogs.ImportStatistics` (struct)
- `Amazon.CloudWatchLogs.IndexPolicy` (struct)
- `Amazon.CloudWatchLogs.IndexPolicy.Source` (enum)
- `Amazon.CloudWatchLogs.Indirect` (struct)
- `Amazon.CloudWatchLogs.Indirect.Codec` (struct)
- `Amazon.CloudWatchLogs.Indirect.Codec.Buffer` (typealias)
- `Amazon.CloudWatchLogs.Indirect.Codec.Failure` (typealias)
- `Amazon.CloudWatchLogs.Indirect.Codec.Input` (typealias)
- `Amazon.CloudWatchLogs.Indirect.Codec.Output` (typealias)
- `Amazon.CloudWatchLogs.InputLogEvent` (struct)
- `Amazon.CloudWatchLogs.IntegrationDetails` (enum)
- `Amazon.CloudWatchLogs.IntegrationSummary` (struct)
- `Amazon.CloudWatchLogs.IntegrationSummary.IntegrationStatus` (enum)
- `Amazon.CloudWatchLogs.ListAggregateLogGroupSummariesResponse` (struct)
- `Amazon.CloudWatchLogs.ListAnomaliesResponse` (struct)
- `Amazon.CloudWatchLogs.ListIntegrationsResponse` (struct)
- `Amazon.CloudWatchLogs.ListLogAnomalyDetectorsResponse` (struct)
- `Amazon.CloudWatchLogs.ListLogGroupsForQueryResponse` (struct)
- `Amazon.CloudWatchLogs.ListLogGroupsResponse` (struct)
- `Amazon.CloudWatchLogs.ListScheduledQueriesResponse` (struct)
- `Amazon.CloudWatchLogs.ListSourcesForS3TableIntegrationResponse` (struct)
- `Amazon.CloudWatchLogs.ListSyslogConfigurationsResponse` (struct)
- `Amazon.CloudWatchLogs.ListTagsForResourceResponse` (struct)
- `Amazon.CloudWatchLogs.ListTagsLogGroupResponse` (struct)
- `Amazon.CloudWatchLogs.ListToMap` (struct)
- `Amazon.CloudWatchLogs.ListToMap.FlattenedElement` (enum)
- `Amazon.CloudWatchLogs.LiveTailSessionLogEvent` (struct)
- `Amazon.CloudWatchLogs.LiveTailSessionMetadata` (struct)
- `Amazon.CloudWatchLogs.LiveTailSessionStart` (struct)
- `Amazon.CloudWatchLogs.LiveTailSessionUpdate` (struct)
- `Amazon.CloudWatchLogs.LogEvent` (struct)
- `Amazon.CloudWatchLogs.LogFieldType` (struct)
- `Amazon.CloudWatchLogs.LogFieldsListItem` (struct)
- `Amazon.CloudWatchLogs.LogGroup` (struct)
- `Amazon.CloudWatchLogs.LogGroup.DataProtectionStatus` (enum)
- `Amazon.CloudWatchLogs.LogGroup.LogGroupClass` (enum)
- `Amazon.CloudWatchLogs.LogGroupField` (struct)
- `Amazon.CloudWatchLogs.LogGroupImpact` (struct)
- `Amazon.CloudWatchLogs.LogGroupSummary` (struct)
- `Amazon.CloudWatchLogs.LogGroupSummary.LogGroupClass` (enum)
- `Amazon.CloudWatchLogs.LogStream` (struct)
- `Amazon.CloudWatchLogs.LookupTable` (struct)
- `Amazon.CloudWatchLogs.LookupTableConfiguration` (struct)
- `Amazon.CloudWatchLogs.LowerCaseString` (struct)
- `Amazon.CloudWatchLogs.MetricFilter` (struct)
- `Amazon.CloudWatchLogs.MetricFilterMatchRecord` (struct)
- `Amazon.CloudWatchLogs.MetricTransformation` (struct)
- `Amazon.CloudWatchLogs.MetricTransformation.Unit` (enum)
- `Amazon.CloudWatchLogs.MoveKeyEntry` (struct)
- `Amazon.CloudWatchLogs.MoveKeys` (struct)
- `Amazon.CloudWatchLogs.OpenSearchApplication` (struct)
- `Amazon.CloudWatchLogs.OpenSearchCollection` (struct)
- `Amazon.CloudWatchLogs.OpenSearchDataAccessPolicy` (struct)
- `Amazon.CloudWatchLogs.OpenSearchDataSource` (struct)
- `Amazon.CloudWatchLogs.OpenSearchEncryptionPolicy` (struct)
- `Amazon.CloudWatchLogs.OpenSearchIntegrationDetails` (struct)
- `Amazon.CloudWatchLogs.OpenSearchLifecyclePolicy` (struct)
- `Amazon.CloudWatchLogs.OpenSearchNetworkPolicy` (struct)
- `Amazon.CloudWatchLogs.OpenSearchResourceConfig` (struct)
- `Amazon.CloudWatchLogs.OpenSearchResourceStatus` (struct)
- `Amazon.CloudWatchLogs.OpenSearchResourceStatus.Status` (enum)
- `Amazon.CloudWatchLogs.OpenSearchWorkspace` (struct)
- `Amazon.CloudWatchLogs.OtlpDestinationConfiguration` (struct)
- `Amazon.CloudWatchLogs.OutputLogEvent` (struct)
- `Amazon.CloudWatchLogs.ParseCloudfront` (struct)
- `Amazon.CloudWatchLogs.ParseJSON` (struct)
- `Amazon.CloudWatchLogs.ParseKeyValue` (struct)
- `Amazon.CloudWatchLogs.ParsePostgres` (struct)
- `Amazon.CloudWatchLogs.ParseRoute53` (struct)
- `Amazon.CloudWatchLogs.ParseToOCSF` (struct)
- `Amazon.CloudWatchLogs.ParseToOCSF.EventSource` (enum)
- `Amazon.CloudWatchLogs.ParseToOCSF.OcsfVersion` (enum)
- `Amazon.CloudWatchLogs.ParseVPC` (struct)
- `Amazon.CloudWatchLogs.ParseWAF` (struct)
- `Amazon.CloudWatchLogs.PatternToken` (struct)
- `Amazon.CloudWatchLogs.Policy` (struct)
- `Amazon.CloudWatchLogs.Processor` (struct)
- `Amazon.CloudWatchLogs.PutAccountPolicyResponse` (struct)
- `Amazon.CloudWatchLogs.PutDataProtectionPolicyResponse` (struct)
- `Amazon.CloudWatchLogs.PutDeliveryDestinationPolicyResponse` (struct)
- `Amazon.CloudWatchLogs.PutDeliveryDestinationResponse` (struct)
- `Amazon.CloudWatchLogs.PutDeliverySourceResponse` (struct)
- `Amazon.CloudWatchLogs.PutDestinationResponse` (struct)
- `Amazon.CloudWatchLogs.PutIndexPolicyResponse` (struct)
- `Amazon.CloudWatchLogs.PutIntegrationResponse` (struct)
- `Amazon.CloudWatchLogs.PutIntegrationResponse.IntegrationStatus` (enum)
- `Amazon.CloudWatchLogs.PutLogEventsResponse` (struct)
- `Amazon.CloudWatchLogs.PutQueryDefinitionResponse` (struct)
- `Amazon.CloudWatchLogs.PutResourcePolicyResponse` (struct)
- `Amazon.CloudWatchLogs.PutStorageTierPolicyResponse` (struct)
- `Amazon.CloudWatchLogs.PutStorageTierPolicyResponse.StorageTier` (enum)
- `Amazon.CloudWatchLogs.QueryDefinition` (struct)
- `Amazon.CloudWatchLogs.QueryDefinition.QueryLanguage` (enum)
- `Amazon.CloudWatchLogs.QueryInfo` (struct)
- `Amazon.CloudWatchLogs.QueryInfo.QueryLanguage` (enum)
- `Amazon.CloudWatchLogs.QueryInfo.Status` (enum)
- `Amazon.CloudWatchLogs.QueryParameter` (struct)
- `Amazon.CloudWatchLogs.QueryStatistics` (struct)
- `Amazon.CloudWatchLogs.RecordField` (struct)
- `Amazon.CloudWatchLogs.RejectedEntityInfo` (struct)
- `Amazon.CloudWatchLogs.RejectedEntityInfo.ErrorType` (enum)
- `Amazon.CloudWatchLogs.RejectedLogEventsInfo` (struct)
- `Amazon.CloudWatchLogs.RenameKeyEntry` (struct)
- `Amazon.CloudWatchLogs.RenameKeys` (struct)
- `Amazon.CloudWatchLogs.ResourceConfig` (enum)
- `Amazon.CloudWatchLogs.ResourcePolicy` (struct)
- `Amazon.CloudWatchLogs.ResourcePolicy.PolicyScope` (enum)
- `Amazon.CloudWatchLogs.ResultField` (struct)
- `Amazon.CloudWatchLogs.S3Configuration` (struct)
- `Amazon.CloudWatchLogs.S3DeliveryConfiguration` (struct)
- `Amazon.CloudWatchLogs.S3TableIntegrationSource` (struct)
- `Amazon.CloudWatchLogs.S3TableIntegrationSource.Status` (enum)
- `Amazon.CloudWatchLogs.S3TablesIntegration` (struct)
- `Amazon.CloudWatchLogs.ScheduledQueryDestination` (struct)
- `Amazon.CloudWatchLogs.ScheduledQueryDestination.DestinationType` (enum)
- `Amazon.CloudWatchLogs.ScheduledQueryDestination.Status` (enum)
- `Amazon.CloudWatchLogs.ScheduledQuerySummary` (struct)
- `Amazon.CloudWatchLogs.ScheduledQuerySummary.LastExecutionStatus` (enum)
- `Amazon.CloudWatchLogs.ScheduledQuerySummary.ScheduleType` (enum)
- `Amazon.CloudWatchLogs.ScheduledQuerySummary.State` (enum)
- `Amazon.CloudWatchLogs.SearchedLogStream` (struct)
- `Amazon.CloudWatchLogs.SplitString` (struct)
- `Amazon.CloudWatchLogs.SplitStringEntry` (struct)
- `Amazon.CloudWatchLogs.StartLiveTailResponseStream` (enum)
- `Amazon.CloudWatchLogs.StartQueryResponse` (struct)
- `Amazon.CloudWatchLogs.StopQueryResponse` (struct)
- `Amazon.CloudWatchLogs.SubscriptionFilter` (struct)
- `Amazon.CloudWatchLogs.SubscriptionFilter.Distribution` (enum)
- `Amazon.CloudWatchLogs.SubstituteString` (struct)
- `Amazon.CloudWatchLogs.SubstituteStringEntry` (struct)
- `Amazon.CloudWatchLogs.SuppressionPeriod` (struct)
- `Amazon.CloudWatchLogs.SuppressionPeriod.SuppressionUnit` (enum)
- `Amazon.CloudWatchLogs.SyslogConfiguration` (struct)
- `Amazon.CloudWatchLogs.TagFilter` (struct)
- `Amazon.CloudWatchLogs.TestMetricFilterResponse` (struct)
- `Amazon.CloudWatchLogs.TestTransformerResponse` (struct)
- `Amazon.CloudWatchLogs.TransformedLogRecord` (struct)
- `Amazon.CloudWatchLogs.TriggerHistoryRecord` (struct)
- `Amazon.CloudWatchLogs.TriggerHistoryRecord.ExecutionStatus` (enum)
- `Amazon.CloudWatchLogs.TrimString` (struct)
- `Amazon.CloudWatchLogs.TypeConverter` (struct)
- `Amazon.CloudWatchLogs.TypeConverterEntry` (struct)
- `Amazon.CloudWatchLogs.TypeConverterEntry.TypeValue` (enum)
- `Amazon.CloudWatchLogs.UpdateLookupTableResponse` (struct)
- `Amazon.CloudWatchLogs.UpdateScheduledQueryResponse` (struct)
- `Amazon.CloudWatchLogs.UpdateScheduledQueryResponse.LastExecutionStatus` (enum)
- `Amazon.CloudWatchLogs.UpdateScheduledQueryResponse.QueryLanguage` (enum)
- `Amazon.CloudWatchLogs.UpdateScheduledQueryResponse.ScheduleType` (enum)
- `Amazon.CloudWatchLogs.UpdateScheduledQueryResponse.State` (enum)
- `Amazon.CloudWatchLogs.UpperCaseString` (struct)

### Amazon_CloudWatch_Logs

- `Amazon.CloudWatchLogs.API` (typealias)
- `Amazon.CloudWatchLogs.Path` (struct)
- `AmazonCloudWatchLogsContracts` (enum)
- `AmazonCloudWatchLogsContracts.API` (struct)
- `AmazonCloudWatchLogsContracts.API.GetLogObject.Part` (typealias)
- `AmazonCloudWatchLogsContracts.API.Interface` (protocol)
- `AmazonCloudWatchLogsContracts.API.Request` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.AssociateKmsKey` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.AssociateSourceToS3TableIntegration` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.CancelExportTask` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.CancelImportTask` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.CreateDelivery` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.CreateExportTask` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.CreateImportTask` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.CreateLogAnomalyDetector` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.CreateLogAnomalyDetector.EvaluationFrequency` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.CreateLogGroup` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.CreateLogGroup.LogGroupClass` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.CreateLogStream` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.CreateLookupTable` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.CreateScheduledQuery` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.CreateScheduledQuery.QueryLanguage` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.CreateScheduledQuery.State` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.DeleteAccountPolicy` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DeleteAccountPolicy.PolicyType` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.DeleteDataProtectionPolicy` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DeleteDelivery` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DeleteDeliveryDestination` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DeleteDeliveryDestinationPolicy` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DeleteDeliverySource` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DeleteDestination` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DeleteIndexPolicy` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DeleteIntegration` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DeleteLogAnomalyDetector` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DeleteLogGroup` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DeleteLogStream` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DeleteLookupTable` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DeleteMetricFilter` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DeleteQueryDefinition` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DeleteResourcePolicy` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DeleteRetentionPolicy` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DeleteScheduledQuery` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DeleteSubscriptionFilter` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DeleteSyslogConfiguration` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DeleteTransformer` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeAccountPolicies` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeAccountPolicies.PolicyType` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeConfigurationTemplates` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeConfigurationTemplates.DeliveryDestinationTypes` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeDeliveries` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeDeliveryDestinations` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeDeliverySources` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeDestinations` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeExportTasks` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeExportTasks.StatusCode` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeFieldIndexes` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeFieldIndexes.IndexCategories` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeImportTaskBatches` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeImportTaskBatches.BatchImportStatus` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeImportTasks` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeImportTasks.ImportStatus` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeIndexPolicies` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeLogGroups` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeLogGroups.LogGroupClass` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeLogStreams` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeLogStreams.OrderBy` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeLookupTables` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeMetricFilters` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeQueries` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeQueries.QueryLanguage` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeQueries.Status` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeQueryDefinitions` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeQueryDefinitions.QueryLanguage` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeResourcePolicies` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeResourcePolicies.PolicyScope` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.DescribeSubscriptionFilters` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DisassociateKmsKey` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.DisassociateSourceFromS3TableIntegration` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.FilterLogEvents` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.GetDataProtectionPolicy` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.GetDelivery` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.GetDeliveryDestination` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.GetDeliveryDestinationPolicy` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.GetDeliverySource` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.GetIntegration` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.GetLogAnomalyDetector` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.GetLogEvents` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.GetLogFields` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.GetLogGroupFields` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.GetLogObject` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.GetLogRecord` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.GetLookupTable` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.GetQueryResults` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.GetScheduledQuery` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.GetScheduledQueryHistory` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.GetScheduledQueryHistory.ExecutionStatuses` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.GetStorageTierPolicy` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.GetTransformer` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.ListAggregateLogGroupSummaries` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.ListAggregateLogGroupSummaries.GroupBy` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.ListAggregateLogGroupSummaries.LogGroupClass` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.ListAnomalies` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.ListAnomalies.SuppressionState` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.ListIntegrations` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.ListIntegrations.IntegrationStatus` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.ListLogAnomalyDetectors` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.ListLogGroups` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.ListLogGroups.LogGroupClass` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.ListLogGroupsForQuery` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.ListScheduledQueries` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.ListScheduledQueries.ScheduleType` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.ListScheduledQueries.State` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.ListSourcesForS3TableIntegration` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.ListSyslogConfigurations` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.ListTagsForResource` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.ListTagsLogGroup` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.PutAccountPolicy` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.PutAccountPolicy.PolicyType` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.PutBearerTokenAuthentication` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.PutDataProtectionPolicy` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.PutDeliveryDestination` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.PutDeliveryDestination.DeliveryDestinationType` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.PutDeliveryDestination.OutputFormat` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.PutDeliveryDestinationPolicy` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.PutDeliverySource` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.PutDestination` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.PutDestinationPolicy` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.PutIndexPolicy` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.PutIntegration` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.PutIntegration.IntegrationType` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.PutLogEvents` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.PutLogGroupDeletionProtection` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.PutMetricFilter` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.PutQueryDefinition` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.PutQueryDefinition.QueryLanguage` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.PutResourcePolicy` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.PutRetentionPolicy` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.PutStorageTierPolicy` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.PutStorageTierPolicy.StorageTier` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.PutSubscriptionFilter` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.PutSubscriptionFilter.Distribution` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.PutSyslogConfiguration` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.PutTransformer` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.StartLiveTail` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.StartQuery` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.StartQuery.QueryLanguage` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.StopQuery` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.TagLogGroup` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.TagResource` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.TestMetricFilter` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.TestTransformer` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.UntagLogGroup` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.UntagResource` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.UpdateAnomaly` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.UpdateAnomaly.SuppressionType` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.UpdateDeliveryConfiguration` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.UpdateLogAnomalyDetector` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.UpdateLogAnomalyDetector.EvaluationFrequency` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.UpdateLookupTable` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.UpdateScheduledQuery` (struct)
- `AmazonCloudWatchLogsContracts.API.Request.UpdateScheduledQuery.QueryLanguage` (enum)
- `AmazonCloudWatchLogsContracts.API.Request.UpdateScheduledQuery.State` (enum)
- `AmazonCloudWatchLogsContracts.API.StartLiveTail.Part` (typealias)

### Amazon_CloudWatch_Logs_Test_Support

- `AmazonCloudWatchLogsContracts.API.Laws` (enum)

## Operations

### `AmazonCloudWatchLogsContracts.API`

- `associateKmsKey(_:)`: `POST /`
- `associateSourceToS3TableIntegration(_:)`: `POST /`
- `cancelExportTask(_:)`: `POST /`
- `cancelImportTask(_:)`: `POST /`
- `createDelivery(_:)`: `POST /`
- `createExportTask(_:)`: `POST /`
- `createImportTask(_:)`: `POST /`
- `createLogAnomalyDetector(_:)`: `POST /`
- `createLogGroup(_:)`: `POST /`
- `createLogStream(_:)`: `POST /`
- `createLookupTable(_:)`: `POST /`
- `createScheduledQuery(_:)`: `POST /`
- `deleteAccountPolicy(_:)`: `POST /`
- `deleteDataProtectionPolicy(_:)`: `POST /`
- `deleteDelivery(_:)`: `POST /`
- `deleteDeliveryDestination(_:)`: `POST /`
- `deleteDeliveryDestinationPolicy(_:)`: `POST /`
- `deleteDeliverySource(_:)`: `POST /`
- `deleteDestination(_:)`: `POST /`
- `deleteIndexPolicy(_:)`: `POST /`
- `deleteIntegration(_:)`: `POST /`
- `deleteLogAnomalyDetector(_:)`: `POST /`
- `deleteLogGroup(_:)`: `POST /`
- `deleteLogStream(_:)`: `POST /`
- `deleteLookupTable(_:)`: `POST /`
- `deleteMetricFilter(_:)`: `POST /`
- `deleteQueryDefinition(_:)`: `POST /`
- `deleteResourcePolicy(_:)`: `POST /`
- `deleteRetentionPolicy(_:)`: `POST /`
- `deleteScheduledQuery(_:)`: `POST /`
- `deleteSubscriptionFilter(_:)`: `POST /`
- `deleteSyslogConfiguration(_:)`: `POST /`
- `deleteTransformer(_:)`: `POST /`
- `describeAccountPolicies(_:)`: `POST /`
- `describeConfigurationTemplates(_:)`: `POST /`
- `describeDeliveries(_:)`: `POST /`
- `describeDeliveryDestinations(_:)`: `POST /`
- `describeDeliverySources(_:)`: `POST /`
- `describeDestinations(_:)`: `POST /`
- `describeExportTasks(_:)`: `POST /`
- `describeFieldIndexes(_:)`: `POST /`
- `describeImportTaskBatches(_:)`: `POST /`
- `describeImportTasks(_:)`: `POST /`
- `describeIndexPolicies(_:)`: `POST /`
- `describeLogGroups(_:)`: `POST /`
- `describeLogStreams(_:)`: `POST /`
- `describeLookupTables(_:)`: `POST /`
- `describeMetricFilters(_:)`: `POST /`
- `describeQueries(_:)`: `POST /`
- `describeQueryDefinitions(_:)`: `POST /`
- `describeResourcePolicies(_:)`: `POST /`
- `describeSubscriptionFilters(_:)`: `POST /`
- `disassociateKmsKey(_:)`: `POST /`
- `disassociateSourceFromS3TableIntegration(_:)`: `POST /`
- `filterLogEvents(_:)`: `POST /`
- `getDataProtectionPolicy(_:)`: `POST /`
- `getDelivery(_:)`: `POST /`
- `getDeliveryDestination(_:)`: `POST /`
- `getDeliveryDestinationPolicy(_:)`: `POST /`
- `getDeliverySource(_:)`: `POST /`
- `getIntegration(_:)`: `POST /`
- `getLogAnomalyDetector(_:)`: `POST /`
- `getLogEvents(_:)`: `POST /`
- `getLogFields(_:)`: `POST /`
- `getLogGroupFields(_:)`: `POST /`
- `getLogObject(_:)`: `POST //stream-/`
- `getLogRecord(_:)`: `POST /`
- `getLookupTable(_:)`: `POST /`
- `getQueryResults(_:)`: `POST /`
- `getScheduledQuery(_:)`: `POST /`
- `getScheduledQueryHistory(_:)`: `POST /`
- `getStorageTierPolicy(_:)`: `POST /`
- `getTransformer(_:)`: `POST /`
- `listAggregateLogGroupSummaries(_:)`: `POST /`
- `listAnomalies(_:)`: `POST /`
- `listIntegrations(_:)`: `POST /`
- `listLogAnomalyDetectors(_:)`: `POST /`
- `listLogGroups(_:)`: `POST /`
- `listLogGroupsForQuery(_:)`: `POST /`
- `listScheduledQueries(_:)`: `POST /`
- `listSourcesForS3TableIntegration(_:)`: `POST /`
- `listSyslogConfigurations(_:)`: `POST /`
- `listTagsForResource(_:)`: `POST /`
- `listTagsLogGroup(_:)`: `POST /`
- `putAccountPolicy(_:)`: `POST /`
- `putBearerTokenAuthentication(_:)`: `POST /`
- `putDataProtectionPolicy(_:)`: `POST /`
- `putDeliveryDestination(_:)`: `POST /`
- `putDeliveryDestinationPolicy(_:)`: `POST /`
- `putDeliverySource(_:)`: `POST /`
- `putDestination(_:)`: `POST /`
- `putDestinationPolicy(_:)`: `POST /`
- `putIndexPolicy(_:)`: `POST /`
- `putIntegration(_:)`: `POST /`
- `putLogEvents(_:)`: `POST /`
- `putLogGroupDeletionProtection(_:)`: `POST /`
- `putMetricFilter(_:)`: `POST /`
- `putQueryDefinition(_:)`: `POST /`
- `putResourcePolicy(_:)`: `POST /`
- `putRetentionPolicy(_:)`: `POST /`
- `putStorageTierPolicy(_:)`: `POST /`
- `putSubscriptionFilter(_:)`: `POST /`
- `putSyslogConfiguration(_:)`: `POST /`
- `putTransformer(_:)`: `POST /`
- `startLiveTail(_:)`: `POST //stream-/`
- `startQuery(_:)`: `POST /`
- `stopQuery(_:)`: `POST /`
- `tagLogGroup(_:)`: `POST /`
- `tagResource(_:)`: `POST /`
- `testMetricFilter(_:)`: `POST /`
- `testTransformer(_:)`: `POST /`
- `untagLogGroup(_:)`: `POST /`
- `untagResource(_:)`: `POST /`
- `updateAnomaly(_:)`: `POST /`
- `updateDeliveryConfiguration(_:)`: `POST /`
- `updateLogAnomalyDetector(_:)`: `POST /`
- `updateLookupTable(_:)`: `POST /`
- `updateScheduledQuery(_:)`: `POST /`

## Laws

- `Amazon.CloudWatchLogs.API.Laws.reads(_:)`

## Left out

- The end of a streamed reply. Amazon states no last event for `startLiveTail` or `getLogObject`, so a stream that stops between two events looks complete; one that stops within an event, or carries an exception, throws. Amazon closes a live tail session after three hours.
- The addresses of Amazon's partition in China and of its isolated regions: give `HTTP.Client.origin` an address of your own.
- A `clientToken` made for you in `putQueryDefinition`. Give a UUID, and the same one when the call is repeated.
- Going through the pages of a list by itself: a reply holds `nextToken`, which the next call takes.

## Notice

`Tests/Fixtures/smithy.json` is Amazon's own model of the service, copied unchanged from [aws/api-models-aws](https://github.com/aws/api-models-aws/blob/main/models/cloudwatch-logs/service/2014-03-28/cloudwatch-logs-2014-03-28.json). The [weekly update](.github/workflows/update.yml) copies it again. It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`, with Amazon's notice in `Tests/Fixtures/NOTICE`; so does `Tests/Fixtures/openapi.json`, which [amazon-smithy](https://github.com/rule-codes/amazon-smithy) makes from it. The licences of this package cover only what we add. This package is independent of Amazon, which neither makes nor endorses it. The model gives no examples, so the tests use requests and replies written for them.
