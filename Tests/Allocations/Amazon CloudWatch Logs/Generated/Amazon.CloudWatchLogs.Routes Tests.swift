#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_CloudWatch_Logs
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonCloudWatchLogsContracts.API.AssociateKmsKey.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.AssociateKmsKey.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.AssociateSourceToS3TableIntegration.route", expected: 1) {
                Benchmark.consume(AmazonCloudWatchLogsContracts.API.AssociateSourceToS3TableIntegration.route)
            }
            Self.record("AmazonCloudWatchLogsContracts.API.CancelExportTask.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.CancelExportTask.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.CancelImportTask.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.CancelImportTask.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.CreateDelivery.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.CreateDelivery.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.CreateExportTask.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.CreateExportTask.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.CreateImportTask.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.CreateImportTask.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.CreateLogAnomalyDetector.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.CreateLogAnomalyDetector.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.CreateLogGroup.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.CreateLogGroup.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.CreateLogStream.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.CreateLogStream.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.CreateLookupTable.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.CreateLookupTable.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.CreateScheduledQuery.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.CreateScheduledQuery.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DeleteAccountPolicy.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DeleteAccountPolicy.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DeleteDataProtectionPolicy.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DeleteDataProtectionPolicy.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DeleteDelivery.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DeleteDelivery.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DeleteDeliveryDestination.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DeleteDeliveryDestination.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DeleteDeliveryDestinationPolicy.route", expected: 1) {
                Benchmark.consume(AmazonCloudWatchLogsContracts.API.DeleteDeliveryDestinationPolicy.route)
            }
            Self.record("AmazonCloudWatchLogsContracts.API.DeleteDeliverySource.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DeleteDeliverySource.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DeleteDestination.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DeleteDestination.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DeleteIndexPolicy.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DeleteIndexPolicy.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DeleteIntegration.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DeleteIntegration.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DeleteLogAnomalyDetector.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DeleteLogAnomalyDetector.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DeleteLogGroup.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DeleteLogGroup.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DeleteLogStream.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DeleteLogStream.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DeleteLookupTable.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DeleteLookupTable.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DeleteMetricFilter.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DeleteMetricFilter.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DeleteQueryDefinition.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DeleteQueryDefinition.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DeleteResourcePolicy.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DeleteResourcePolicy.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DeleteRetentionPolicy.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DeleteRetentionPolicy.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DeleteScheduledQuery.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DeleteScheduledQuery.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DeleteSubscriptionFilter.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DeleteSubscriptionFilter.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DeleteSyslogConfiguration.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DeleteSyslogConfiguration.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DeleteTransformer.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DeleteTransformer.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DescribeAccountPolicies.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DescribeAccountPolicies.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DescribeConfigurationTemplates.route", expected: 1) {
                Benchmark.consume(AmazonCloudWatchLogsContracts.API.DescribeConfigurationTemplates.route)
            }
            Self.record("AmazonCloudWatchLogsContracts.API.DescribeDeliveries.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DescribeDeliveries.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DescribeDeliveryDestinations.route", expected: 1) {
                Benchmark.consume(AmazonCloudWatchLogsContracts.API.DescribeDeliveryDestinations.route)
            }
            Self.record("AmazonCloudWatchLogsContracts.API.DescribeDeliverySources.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DescribeDeliverySources.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DescribeDestinations.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DescribeDestinations.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DescribeExportTasks.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DescribeExportTasks.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DescribeFieldIndexes.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DescribeFieldIndexes.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DescribeImportTaskBatches.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DescribeImportTaskBatches.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DescribeImportTasks.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DescribeImportTasks.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DescribeIndexPolicies.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DescribeIndexPolicies.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DescribeLogGroups.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DescribeLogGroups.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DescribeLogStreams.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DescribeLogStreams.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DescribeLookupTables.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DescribeLookupTables.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DescribeMetricFilters.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DescribeMetricFilters.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DescribeQueries.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DescribeQueries.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DescribeQueryDefinitions.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DescribeQueryDefinitions.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("AmazonCloudWatchLogsContracts.API.DescribeResourcePolicies.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DescribeResourcePolicies.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DescribeSubscriptionFilters.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DescribeSubscriptionFilters.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DisassociateKmsKey.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.DisassociateKmsKey.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.DisassociateSourceFromS3TableIntegration.route", expected: 1) {
                Benchmark.consume(AmazonCloudWatchLogsContracts.API.DisassociateSourceFromS3TableIntegration.route)
            }
            Self.record("AmazonCloudWatchLogsContracts.API.FilterLogEvents.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.FilterLogEvents.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.GetDataProtectionPolicy.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.GetDataProtectionPolicy.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.GetDelivery.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.GetDelivery.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.GetDeliveryDestination.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.GetDeliveryDestination.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.GetDeliveryDestinationPolicy.route", expected: 1) {
                Benchmark.consume(AmazonCloudWatchLogsContracts.API.GetDeliveryDestinationPolicy.route)
            }
            Self.record("AmazonCloudWatchLogsContracts.API.GetDeliverySource.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.GetDeliverySource.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.GetIntegration.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.GetIntegration.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.GetLogAnomalyDetector.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.GetLogAnomalyDetector.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.GetLogEvents.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.GetLogEvents.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.GetLogFields.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.GetLogFields.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.GetLogGroupFields.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.GetLogGroupFields.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.GetLogObject.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.GetLogObject.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.GetLogRecord.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.GetLogRecord.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.GetLookupTable.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.GetLookupTable.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.GetQueryResults.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.GetQueryResults.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.GetScheduledQuery.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.GetScheduledQuery.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.GetScheduledQueryHistory.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.GetScheduledQueryHistory.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.GetStorageTierPolicy.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.GetStorageTierPolicy.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.GetTransformer.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.GetTransformer.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.ListAggregateLogGroupSummaries.route", expected: 1) {
                Benchmark.consume(AmazonCloudWatchLogsContracts.API.ListAggregateLogGroupSummaries.route)
            }
            Self.record("AmazonCloudWatchLogsContracts.API.ListAnomalies.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.ListAnomalies.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.ListIntegrations.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.ListIntegrations.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.ListLogAnomalyDetectors.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.ListLogAnomalyDetectors.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.ListLogGroups.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.ListLogGroups.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.ListLogGroupsForQuery.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.ListLogGroupsForQuery.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.ListScheduledQueries.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.ListScheduledQueries.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.ListSourcesForS3TableIntegration.route", expected: 1) {
                Benchmark.consume(AmazonCloudWatchLogsContracts.API.ListSourcesForS3TableIntegration.route)
            }
            Self.record("AmazonCloudWatchLogsContracts.API.ListSyslogConfigurations.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.ListSyslogConfigurations.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.ListTagsForResource.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.ListTagsForResource.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.ListTagsLogGroup.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.ListTagsLogGroup.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.PutAccountPolicy.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.PutAccountPolicy.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.PutBearerTokenAuthentication.route", expected: 1) {
                Benchmark.consume(AmazonCloudWatchLogsContracts.API.PutBearerTokenAuthentication.route)
            }
            Self.record("AmazonCloudWatchLogsContracts.API.PutDataProtectionPolicy.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.PutDataProtectionPolicy.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.PutDeliveryDestination.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.PutDeliveryDestination.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.PutDeliveryDestinationPolicy.route", expected: 1) {
                Benchmark.consume(AmazonCloudWatchLogsContracts.API.PutDeliveryDestinationPolicy.route)
            }
            Self.record("AmazonCloudWatchLogsContracts.API.PutDeliverySource.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.PutDeliverySource.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.PutDestination.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.PutDestination.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.PutDestinationPolicy.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.PutDestinationPolicy.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.PutIndexPolicy.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.PutIndexPolicy.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.PutIntegration.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.PutIntegration.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.PutLogEvents.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.PutLogEvents.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.PutLogGroupDeletionProtection.route", expected: 1) {
                Benchmark.consume(AmazonCloudWatchLogsContracts.API.PutLogGroupDeletionProtection.route)
            }
            Self.record("AmazonCloudWatchLogsContracts.API.PutMetricFilter.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.PutMetricFilter.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.PutQueryDefinition.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.PutQueryDefinition.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.PutResourcePolicy.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.PutResourcePolicy.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.PutRetentionPolicy.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.PutRetentionPolicy.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("AmazonCloudWatchLogsContracts.API.PutStorageTierPolicy.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.PutStorageTierPolicy.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.PutSubscriptionFilter.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.PutSubscriptionFilter.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.PutSyslogConfiguration.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.PutSyslogConfiguration.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.PutTransformer.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.PutTransformer.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.StartLiveTail.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.StartLiveTail.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.StartQuery.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.StartQuery.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.StopQuery.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.StopQuery.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.TagLogGroup.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.TagLogGroup.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.TagResource.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.TagResource.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.TestMetricFilter.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.TestMetricFilter.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.TestTransformer.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.TestTransformer.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.UntagLogGroup.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.UntagLogGroup.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.UntagResource.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.UntagResource.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.UpdateAnomaly.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.UpdateAnomaly.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.UpdateDeliveryConfiguration.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.UpdateDeliveryConfiguration.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.UpdateLogAnomalyDetector.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.UpdateLogAnomalyDetector.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.UpdateLookupTable.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.UpdateLookupTable.route) }
            Self.record("AmazonCloudWatchLogsContracts.API.UpdateScheduledQuery.route", expected: 1) { Benchmark.consume(AmazonCloudWatchLogsContracts.API.UpdateScheduledQuery.route) }
        }
    }
#endif
