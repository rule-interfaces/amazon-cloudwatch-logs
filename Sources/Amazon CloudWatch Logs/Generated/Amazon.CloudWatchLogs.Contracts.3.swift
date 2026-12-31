public import Amazon_CloudWatchLogs_Types
public import HTTP
public import HTTP_Router_Interface

extension Amazon.CloudWatchLogs {
    public struct Path: Sendable {
        package let contract: AmazonCloudWatchLogsContracts.API

        public init(_ api: AmazonCloudWatchLogsContracts.API) { contract = api }
    }
}

extension Amazon.CloudWatchLogs.Path {
    public func associateKmsKey(kmsKeyId: String, logGroupName: String? = nil, resourceIdentifier: String? = nil) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.associateKmsKey(AmazonCloudWatchLogsContracts.API.Request.AssociateKmsKey(kmsKeyId: kmsKeyId, logGroupName: logGroupName, resourceIdentifier: resourceIdentifier))
    }

    public func associateSourceToS3TableIntegration(
        integrationArn: String,
        dataSource: Amazon.CloudWatchLogs.DataSource
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.AssociateSourceToS3TableIntegrationResponse {
        try await self.contract.associateSourceToS3TableIntegration(
            AmazonCloudWatchLogsContracts.API.Request.AssociateSourceToS3TableIntegration(integrationArn: integrationArn, dataSource: dataSource)
        )
    }

    public func cancelExportTask(taskId: String) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.cancelExportTask(AmazonCloudWatchLogsContracts.API.Request.CancelExportTask(taskId: taskId))
    }

    public func cancelImportTask(importId: String) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.CancelImportTaskResponse {
        try await self.contract.cancelImportTask(AmazonCloudWatchLogsContracts.API.Request.CancelImportTask(importId: importId))
    }

    public func createDelivery(
        deliverySourceName: String,
        deliveryDestinationArn: String,
        recordFields: [String]? = nil,
        fieldDelimiter: String? = nil,
        s3DeliveryConfiguration: Amazon.CloudWatchLogs.S3DeliveryConfiguration? = nil,
        tags: [String: String]? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.CreateDeliveryResponse {
        try await self.contract.createDelivery(
            AmazonCloudWatchLogsContracts.API.Request.CreateDelivery(
                deliverySourceName: deliverySourceName,
                deliveryDestinationArn: deliveryDestinationArn,
                recordFields: recordFields,
                fieldDelimiter: fieldDelimiter,
                s3DeliveryConfiguration: s3DeliveryConfiguration,
                tags: tags
            )
        )
    }

    public func createExportTask(
        logGroupName: String,
        from: Int64,
        to: Int64,
        destination: String,
        taskName: String? = nil,
        logStreamNamePrefix: String? = nil,
        destinationPrefix: String? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.CreateExportTaskResponse {
        try await self.contract.createExportTask(
            AmazonCloudWatchLogsContracts.API.Request.CreateExportTask(
                logGroupName: logGroupName,
                from: from,
                to: to,
                destination: destination,
                taskName: taskName,
                logStreamNamePrefix: logStreamNamePrefix,
                destinationPrefix: destinationPrefix
            )
        )
    }

    public func createImportTask(
        importSourceArn: String,
        importRoleArn: String,
        importFilter: Amazon.CloudWatchLogs.ImportFilter? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.CreateImportTaskResponse {
        try await self.contract.createImportTask(AmazonCloudWatchLogsContracts.API.Request.CreateImportTask(importSourceArn: importSourceArn, importRoleArn: importRoleArn, importFilter: importFilter))
    }

    public func createLogAnomalyDetector(
        logGroupArnList: [String],
        detectorName: String? = nil,
        evaluationFrequency: AmazonCloudWatchLogsContracts.API.Request.CreateLogAnomalyDetector.EvaluationFrequency? = nil,
        filterPattern: String? = nil,
        kmsKeyId: String? = nil,
        anomalyVisibilityTime: Int64? = nil,
        tags: [String: String]? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.CreateLogAnomalyDetectorResponse {
        try await self.contract.createLogAnomalyDetector(
            AmazonCloudWatchLogsContracts.API.Request.CreateLogAnomalyDetector(
                logGroupArnList: logGroupArnList,
                detectorName: detectorName,
                evaluationFrequency: evaluationFrequency,
                filterPattern: filterPattern,
                kmsKeyId: kmsKeyId,
                anomalyVisibilityTime: anomalyVisibilityTime,
                tags: tags
            )
        )
    }

    public func createLogGroup(
        logGroupName: String,
        kmsKeyId: String? = nil,
        tags: [String: String]? = nil,
        logGroupClass: AmazonCloudWatchLogsContracts.API.Request.CreateLogGroup.LogGroupClass? = nil,
        deletionProtectionEnabled: Bool? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.createLogGroup(
            AmazonCloudWatchLogsContracts.API.Request.CreateLogGroup(
                logGroupName: logGroupName,
                kmsKeyId: kmsKeyId,
                tags: tags,
                logGroupClass: logGroupClass,
                deletionProtectionEnabled: deletionProtectionEnabled
            )
        )
    }

    public func createLogStream(logGroupName: String, logStreamName: String) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.createLogStream(AmazonCloudWatchLogsContracts.API.Request.CreateLogStream(logGroupName: logGroupName, logStreamName: logStreamName))
    }

    public func createLookupTable(
        lookupTableName: String,
        description: String? = nil,
        tableBody: String? = nil,
        queryId: String? = nil,
        kmsKeyId: String? = nil,
        tags: [String: String]? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.CreateLookupTableResponse {
        try await self.contract.createLookupTable(
            AmazonCloudWatchLogsContracts.API.Request.CreateLookupTable(
                lookupTableName: lookupTableName,
                description: description,
                tableBody: tableBody,
                queryId: queryId,
                kmsKeyId: kmsKeyId,
                tags: tags
            )
        )
    }

    public func createScheduledQuery(
        name: String,
        queryLanguage: AmazonCloudWatchLogsContracts.API.Request.CreateScheduledQuery.QueryLanguage,
        queryString: String,
        scheduleExpression: String,
        executionRoleArn: String,
        description: String? = nil,
        logGroupIdentifiers: [String]? = nil,
        timezone: String? = nil,
        startTimeOffset: Int64? = nil,
        endTimeOffset: Int64? = nil,
        destinationConfiguration: Amazon.CloudWatchLogs.DestinationConfiguration? = nil,
        scheduleStartTime: Int64? = nil,
        scheduleEndTime: Int64? = nil,
        state: AmazonCloudWatchLogsContracts.API.Request.CreateScheduledQuery.State? = nil,
        tags: [String: String]? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.CreateScheduledQueryResponse {
        try await self.contract.createScheduledQuery(
            AmazonCloudWatchLogsContracts.API.Request.CreateScheduledQuery(
                name: name,
                queryLanguage: queryLanguage,
                queryString: queryString,
                scheduleExpression: scheduleExpression,
                executionRoleArn: executionRoleArn,
                description: description,
                logGroupIdentifiers: logGroupIdentifiers,
                timezone: timezone,
                startTimeOffset: startTimeOffset,
                endTimeOffset: endTimeOffset,
                destinationConfiguration: destinationConfiguration,
                scheduleStartTime: scheduleStartTime,
                scheduleEndTime: scheduleEndTime,
                state: state,
                tags: tags
            )
        )
    }

    public func deleteAccountPolicy(
        policyName: String,
        policyType: AmazonCloudWatchLogsContracts.API.Request.DeleteAccountPolicy.PolicyType,
        dryRun: Bool? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DeleteAccountPolicyResponse {
        try await self.contract.deleteAccountPolicy(AmazonCloudWatchLogsContracts.API.Request.DeleteAccountPolicy(policyName: policyName, policyType: policyType, dryRun: dryRun))
    }

    public func deleteDataProtectionPolicy(logGroupIdentifier: String) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.deleteDataProtectionPolicy(AmazonCloudWatchLogsContracts.API.Request.DeleteDataProtectionPolicy(logGroupIdentifier: logGroupIdentifier))
    }

    public func deleteDelivery(id: String) async throws(Amazon.CloudWatchLogs.Failure) { try await self.contract.deleteDelivery(AmazonCloudWatchLogsContracts.API.Request.DeleteDelivery(id: id)) }

    public func deleteDeliveryDestination(name: String) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.deleteDeliveryDestination(AmazonCloudWatchLogsContracts.API.Request.DeleteDeliveryDestination(name: name))
    }

    public func deleteDeliveryDestinationPolicy(deliveryDestinationName: String) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.deleteDeliveryDestinationPolicy(AmazonCloudWatchLogsContracts.API.Request.DeleteDeliveryDestinationPolicy(deliveryDestinationName: deliveryDestinationName))
    }

    public func deleteDeliverySource(name: String) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.deleteDeliverySource(AmazonCloudWatchLogsContracts.API.Request.DeleteDeliverySource(name: name))
    }

    public func deleteDestination(destinationName: String) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.deleteDestination(AmazonCloudWatchLogsContracts.API.Request.DeleteDestination(destinationName: destinationName))
    }

    public func deleteIndexPolicy(logGroupIdentifier: String) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.deleteIndexPolicy(AmazonCloudWatchLogsContracts.API.Request.DeleteIndexPolicy(logGroupIdentifier: logGroupIdentifier))
    }

    public func deleteIntegration(integrationName: String, force: Bool? = nil) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.deleteIntegration(AmazonCloudWatchLogsContracts.API.Request.DeleteIntegration(integrationName: integrationName, force: force))
    }

    public func deleteLogAnomalyDetector(anomalyDetectorArn: String) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.deleteLogAnomalyDetector(AmazonCloudWatchLogsContracts.API.Request.DeleteLogAnomalyDetector(anomalyDetectorArn: anomalyDetectorArn))
    }

    public func deleteLogGroup(logGroupName: String) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.deleteLogGroup(AmazonCloudWatchLogsContracts.API.Request.DeleteLogGroup(logGroupName: logGroupName))
    }

    public func deleteLogStream(logGroupName: String, logStreamName: String) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.deleteLogStream(AmazonCloudWatchLogsContracts.API.Request.DeleteLogStream(logGroupName: logGroupName, logStreamName: logStreamName))
    }

    public func deleteLookupTable(lookupTableArn: String) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.deleteLookupTable(AmazonCloudWatchLogsContracts.API.Request.DeleteLookupTable(lookupTableArn: lookupTableArn))
    }

    public func deleteMetricFilter(logGroupName: String, filterName: String) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.deleteMetricFilter(AmazonCloudWatchLogsContracts.API.Request.DeleteMetricFilter(logGroupName: logGroupName, filterName: filterName))
    }

    public func deleteQueryDefinition(queryDefinitionId: String) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DeleteQueryDefinitionResponse {
        try await self.contract.deleteQueryDefinition(AmazonCloudWatchLogsContracts.API.Request.DeleteQueryDefinition(queryDefinitionId: queryDefinitionId))
    }

    public func deleteResourcePolicy(policyName: String? = nil, resourceArn: String? = nil, expectedRevisionId: String? = nil) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.deleteResourcePolicy(
            AmazonCloudWatchLogsContracts.API.Request.DeleteResourcePolicy(policyName: policyName, resourceArn: resourceArn, expectedRevisionId: expectedRevisionId)
        )
    }

    public func deleteRetentionPolicy(logGroupName: String) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.deleteRetentionPolicy(AmazonCloudWatchLogsContracts.API.Request.DeleteRetentionPolicy(logGroupName: logGroupName))
    }

    public func deleteScheduledQuery(identifier: String) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.deleteScheduledQuery(AmazonCloudWatchLogsContracts.API.Request.DeleteScheduledQuery(identifier: identifier))
    }

    public func deleteSubscriptionFilter(logGroupName: String, filterName: String) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.deleteSubscriptionFilter(AmazonCloudWatchLogsContracts.API.Request.DeleteSubscriptionFilter(logGroupName: logGroupName, filterName: filterName))
    }

    public func deleteSyslogConfiguration(logGroupIdentifier: String, vpcEndpointId: String? = nil) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.deleteSyslogConfiguration(AmazonCloudWatchLogsContracts.API.Request.DeleteSyslogConfiguration(logGroupIdentifier: logGroupIdentifier, vpcEndpointId: vpcEndpointId))
    }

    public func deleteTransformer(logGroupIdentifier: String) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.deleteTransformer(AmazonCloudWatchLogsContracts.API.Request.DeleteTransformer(logGroupIdentifier: logGroupIdentifier))
    }

    public func describeAccountPolicies(
        policyType: AmazonCloudWatchLogsContracts.API.Request.DescribeAccountPolicies.PolicyType,
        policyName: String? = nil,
        accountIdentifiers: [String]? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeAccountPoliciesResponse {
        try await self.contract.describeAccountPolicies(
            AmazonCloudWatchLogsContracts.API.Request.DescribeAccountPolicies(policyType: policyType, policyName: policyName, accountIdentifiers: accountIdentifiers, nextToken: nextToken)
        )
    }

    public func describeConfigurationTemplates(
        service: String? = nil,
        logTypes: [String]? = nil,
        resourceTypes: [String]? = nil,
        deliveryDestinationTypes: [AmazonCloudWatchLogsContracts.API.Request.DescribeConfigurationTemplates.DeliveryDestinationTypes]? = nil,
        nextToken: String? = nil,
        limit: Int32? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeConfigurationTemplatesResponse {
        try await self.contract.describeConfigurationTemplates(
            AmazonCloudWatchLogsContracts.API.Request.DescribeConfigurationTemplates(
                service: service,
                logTypes: logTypes,
                resourceTypes: resourceTypes,
                deliveryDestinationTypes: deliveryDestinationTypes,
                nextToken: nextToken,
                limit: limit
            )
        )
    }

    public func describeDeliveries(
        nextToken: String? = nil,
        limit: Int32? = nil,
        deliverySourceNames: [String]? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeDeliveriesResponse {
        try await self.contract.describeDeliveries(AmazonCloudWatchLogsContracts.API.Request.DescribeDeliveries(nextToken: nextToken, limit: limit, deliverySourceNames: deliverySourceNames))
    }

    public func describeDeliveryDestinations(
        nextToken: String? = nil,
        limit: Int32? = nil,
        names: [String]? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeDeliveryDestinationsResponse {
        try await self.contract.describeDeliveryDestinations(AmazonCloudWatchLogsContracts.API.Request.DescribeDeliveryDestinations(nextToken: nextToken, limit: limit, names: names))
    }

    public func describeDeliverySources(
        nextToken: String? = nil,
        limit: Int32? = nil,
        resourceArns: [String]? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeDeliverySourcesResponse {
        try await self.contract.describeDeliverySources(AmazonCloudWatchLogsContracts.API.Request.DescribeDeliverySources(nextToken: nextToken, limit: limit, resourceArns: resourceArns))
    }

    public func describeDestinations(
        destinationNamePrefix: String? = nil,
        nextToken: String? = nil,
        limit: Int32? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeDestinationsResponse {
        try await self.contract.describeDestinations(AmazonCloudWatchLogsContracts.API.Request.DescribeDestinations(destinationNamePrefix: destinationNamePrefix, nextToken: nextToken, limit: limit))
    }

    public func describeExportTasks(
        taskId: String? = nil,
        statusCode: AmazonCloudWatchLogsContracts.API.Request.DescribeExportTasks.StatusCode? = nil,
        nextToken: String? = nil,
        limit: Int32? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeExportTasksResponse {
        try await self.contract.describeExportTasks(AmazonCloudWatchLogsContracts.API.Request.DescribeExportTasks(taskId: taskId, statusCode: statusCode, nextToken: nextToken, limit: limit))
    }

    public func describeFieldIndexes(
        logGroupIdentifiers: [String],
        indexCategories: [AmazonCloudWatchLogsContracts.API.Request.DescribeFieldIndexes.IndexCategories]? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeFieldIndexesResponse {
        try await self.contract.describeFieldIndexes(
            AmazonCloudWatchLogsContracts.API.Request.DescribeFieldIndexes(logGroupIdentifiers: logGroupIdentifiers, indexCategories: indexCategories, nextToken: nextToken)
        )
    }

    public func describeImportTaskBatches(
        importId: String,
        batchImportStatus: [AmazonCloudWatchLogsContracts.API.Request.DescribeImportTaskBatches.BatchImportStatus]? = nil,
        limit: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeImportTaskBatchesResponse {
        try await self.contract.describeImportTaskBatches(
            AmazonCloudWatchLogsContracts.API.Request.DescribeImportTaskBatches(importId: importId, batchImportStatus: batchImportStatus, limit: limit, nextToken: nextToken)
        )
    }

    public func describeImportTasks(
        importId: String? = nil,
        importStatus: AmazonCloudWatchLogsContracts.API.Request.DescribeImportTasks.ImportStatus? = nil,
        importSourceArn: String? = nil,
        limit: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeImportTasksResponse {
        try await self.contract.describeImportTasks(
            AmazonCloudWatchLogsContracts.API.Request.DescribeImportTasks(importId: importId, importStatus: importStatus, importSourceArn: importSourceArn, limit: limit, nextToken: nextToken)
        )
    }

    public func describeIndexPolicies(logGroupIdentifiers: [String], nextToken: String? = nil) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeIndexPoliciesResponse {
        try await self.contract.describeIndexPolicies(AmazonCloudWatchLogsContracts.API.Request.DescribeIndexPolicies(logGroupIdentifiers: logGroupIdentifiers, nextToken: nextToken))
    }

    public func describeLogGroups(
        accountIdentifiers: [String]? = nil,
        logGroupNamePrefix: String? = nil,
        logGroupNamePattern: String? = nil,
        nextToken: String? = nil,
        limit: Int32? = nil,
        includeLinkedAccounts: Bool? = nil,
        logGroupClass: AmazonCloudWatchLogsContracts.API.Request.DescribeLogGroups.LogGroupClass? = nil,
        logGroupIdentifiers: [String]? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeLogGroupsResponse {
        try await self.contract.describeLogGroups(
            AmazonCloudWatchLogsContracts.API.Request.DescribeLogGroups(
                accountIdentifiers: accountIdentifiers,
                logGroupNamePrefix: logGroupNamePrefix,
                logGroupNamePattern: logGroupNamePattern,
                nextToken: nextToken,
                limit: limit,
                includeLinkedAccounts: includeLinkedAccounts,
                logGroupClass: logGroupClass,
                logGroupIdentifiers: logGroupIdentifiers
            )
        )
    }

    public func describeLogStreams(
        logGroupName: String? = nil,
        logGroupIdentifier: String? = nil,
        logStreamNamePrefix: String? = nil,
        orderBy: AmazonCloudWatchLogsContracts.API.Request.DescribeLogStreams.OrderBy? = nil,
        descending: Bool? = nil,
        nextToken: String? = nil,
        limit: Int32? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeLogStreamsResponse {
        try await self.contract.describeLogStreams(
            AmazonCloudWatchLogsContracts.API.Request.DescribeLogStreams(
                logGroupName: logGroupName,
                logGroupIdentifier: logGroupIdentifier,
                logStreamNamePrefix: logStreamNamePrefix,
                orderBy: orderBy,
                descending: descending,
                nextToken: nextToken,
                limit: limit
            )
        )
    }

    public func describeLookupTables(
        lookupTableNamePrefix: String? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeLookupTablesResponse {
        try await self.contract.describeLookupTables(
            AmazonCloudWatchLogsContracts.API.Request.DescribeLookupTables(lookupTableNamePrefix: lookupTableNamePrefix, maxResults: maxResults, nextToken: nextToken)
        )
    }

    public func describeMetricFilters(
        logGroupName: String? = nil,
        filterNamePrefix: String? = nil,
        nextToken: String? = nil,
        limit: Int32? = nil,
        metricName: String? = nil,
        metricNamespace: String? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeMetricFiltersResponse {
        try await self.contract.describeMetricFilters(
            AmazonCloudWatchLogsContracts.API.Request.DescribeMetricFilters(
                logGroupName: logGroupName,
                filterNamePrefix: filterNamePrefix,
                nextToken: nextToken,
                limit: limit,
                metricName: metricName,
                metricNamespace: metricNamespace
            )
        )
    }

    public func describeQueries(
        logGroupName: String? = nil,
        status: AmazonCloudWatchLogsContracts.API.Request.DescribeQueries.Status? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        queryLanguage: AmazonCloudWatchLogsContracts.API.Request.DescribeQueries.QueryLanguage? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeQueriesResponse {
        try await self.contract.describeQueries(
            AmazonCloudWatchLogsContracts.API.Request.DescribeQueries(logGroupName: logGroupName, status: status, maxResults: maxResults, nextToken: nextToken, queryLanguage: queryLanguage)
        )
    }

    public func describeQueryDefinitions(
        queryLanguage: AmazonCloudWatchLogsContracts.API.Request.DescribeQueryDefinitions.QueryLanguage? = nil,
        queryDefinitionNamePrefix: String? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeQueryDefinitionsResponse {
        try await self.contract.describeQueryDefinitions(
            AmazonCloudWatchLogsContracts.API.Request.DescribeQueryDefinitions(
                queryLanguage: queryLanguage,
                queryDefinitionNamePrefix: queryDefinitionNamePrefix,
                maxResults: maxResults,
                nextToken: nextToken
            )
        )
    }

    public func describeResourcePolicies(
        nextToken: String? = nil,
        limit: Int32? = nil,
        resourceArn: String? = nil,
        policyScope: AmazonCloudWatchLogsContracts.API.Request.DescribeResourcePolicies.PolicyScope? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeResourcePoliciesResponse {
        try await self.contract.describeResourcePolicies(
            AmazonCloudWatchLogsContracts.API.Request.DescribeResourcePolicies(nextToken: nextToken, limit: limit, resourceArn: resourceArn, policyScope: policyScope)
        )
    }

    public func describeSubscriptionFilters(
        logGroupName: String,
        filterNamePrefix: String? = nil,
        nextToken: String? = nil,
        limit: Int32? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DescribeSubscriptionFiltersResponse {
        try await self.contract.describeSubscriptionFilters(
            AmazonCloudWatchLogsContracts.API.Request.DescribeSubscriptionFilters(logGroupName: logGroupName, filterNamePrefix: filterNamePrefix, nextToken: nextToken, limit: limit)
        )
    }

    public func disassociateKmsKey(logGroupName: String? = nil, resourceIdentifier: String? = nil) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.disassociateKmsKey(AmazonCloudWatchLogsContracts.API.Request.DisassociateKmsKey(logGroupName: logGroupName, resourceIdentifier: resourceIdentifier))
    }

    public func disassociateSourceFromS3TableIntegration(identifier: String) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.DisassociateSourceFromS3TableIntegrationResponse {
        try await self.contract.disassociateSourceFromS3TableIntegration(AmazonCloudWatchLogsContracts.API.Request.DisassociateSourceFromS3TableIntegration(identifier: identifier))
    }

    public func filterLogEvents(
        logGroupName: String? = nil,
        logGroupIdentifier: String? = nil,
        logStreamNames: [String]? = nil,
        logStreamNamePrefix: String? = nil,
        startTime: Int64? = nil,
        endTime: Int64? = nil,
        filterPattern: String? = nil,
        nextToken: String? = nil,
        limit: Int32? = nil,
        startFromHead: Bool? = nil,
        interleaved: Bool? = nil,
        unmask: Bool? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.FilterLogEventsResponse {
        try await self.contract.filterLogEvents(
            AmazonCloudWatchLogsContracts.API.Request.FilterLogEvents(
                logGroupName: logGroupName,
                logGroupIdentifier: logGroupIdentifier,
                logStreamNames: logStreamNames,
                logStreamNamePrefix: logStreamNamePrefix,
                startTime: startTime,
                endTime: endTime,
                filterPattern: filterPattern,
                nextToken: nextToken,
                limit: limit,
                startFromHead: startFromHead,
                interleaved: interleaved,
                unmask: unmask
            )
        )
    }

    public func getDataProtectionPolicy(logGroupIdentifier: String) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetDataProtectionPolicyResponse {
        try await self.contract.getDataProtectionPolicy(AmazonCloudWatchLogsContracts.API.Request.GetDataProtectionPolicy(logGroupIdentifier: logGroupIdentifier))
    }

    public func getDelivery(id: String) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetDeliveryResponse {
        try await self.contract.getDelivery(AmazonCloudWatchLogsContracts.API.Request.GetDelivery(id: id))
    }

    public func getDeliveryDestination(name: String) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetDeliveryDestinationResponse {
        try await self.contract.getDeliveryDestination(AmazonCloudWatchLogsContracts.API.Request.GetDeliveryDestination(name: name))
    }

    public func getDeliveryDestinationPolicy(deliveryDestinationName: String) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetDeliveryDestinationPolicyResponse {
        try await self.contract.getDeliveryDestinationPolicy(AmazonCloudWatchLogsContracts.API.Request.GetDeliveryDestinationPolicy(deliveryDestinationName: deliveryDestinationName))
    }

    public func getDeliverySource(name: String) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetDeliverySourceResponse {
        try await self.contract.getDeliverySource(AmazonCloudWatchLogsContracts.API.Request.GetDeliverySource(name: name))
    }

    public func getIntegration(integrationName: String) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetIntegrationResponse {
        try await self.contract.getIntegration(AmazonCloudWatchLogsContracts.API.Request.GetIntegration(integrationName: integrationName))
    }

    public func getLogAnomalyDetector(anomalyDetectorArn: String) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetLogAnomalyDetectorResponse {
        try await self.contract.getLogAnomalyDetector(AmazonCloudWatchLogsContracts.API.Request.GetLogAnomalyDetector(anomalyDetectorArn: anomalyDetectorArn))
    }

    public func getLogEvents(
        logStreamName: String,
        logGroupName: String? = nil,
        logGroupIdentifier: String? = nil,
        startTime: Int64? = nil,
        endTime: Int64? = nil,
        nextToken: String? = nil,
        limit: Int32? = nil,
        startFromHead: Bool? = nil,
        unmask: Bool? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetLogEventsResponse {
        try await self.contract.getLogEvents(
            AmazonCloudWatchLogsContracts.API.Request.GetLogEvents(
                logStreamName: logStreamName,
                logGroupName: logGroupName,
                logGroupIdentifier: logGroupIdentifier,
                startTime: startTime,
                endTime: endTime,
                nextToken: nextToken,
                limit: limit,
                startFromHead: startFromHead,
                unmask: unmask
            )
        )
    }

    public func getLogFields(dataSourceName: String, dataSourceType: String) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetLogFieldsResponse {
        try await self.contract.getLogFields(AmazonCloudWatchLogsContracts.API.Request.GetLogFields(dataSourceName: dataSourceName, dataSourceType: dataSourceType))
    }

    public func getLogGroupFields(
        logGroupName: String? = nil,
        time: Int64? = nil,
        logGroupIdentifier: String? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetLogGroupFieldsResponse {
        try await self.contract.getLogGroupFields(AmazonCloudWatchLogsContracts.API.Request.GetLogGroupFields(logGroupName: logGroupName, time: time, logGroupIdentifier: logGroupIdentifier))
    }

    public func getLogObject(
        logObjectPointer: String,
        unmask: Bool? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> HTTP.Stream<Amazon.CloudWatchLogs.GetLogObjectResponseStream, Amazon.CloudWatchLogs.Failure> {
        try await self.contract.getLogObject(AmazonCloudWatchLogsContracts.API.Request.GetLogObject(logObjectPointer: logObjectPointer, unmask: unmask))
    }

    public func getLogRecord(logRecordPointer: String, unmask: Bool? = nil) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetLogRecordResponse {
        try await self.contract.getLogRecord(AmazonCloudWatchLogsContracts.API.Request.GetLogRecord(logRecordPointer: logRecordPointer, unmask: unmask))
    }

    public func getLookupTable(lookupTableArn: String) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetLookupTableResponse {
        try await self.contract.getLookupTable(AmazonCloudWatchLogsContracts.API.Request.GetLookupTable(lookupTableArn: lookupTableArn))
    }

    public func getQueryResults(queryId: String, nextToken: String? = nil, maxItems: Int32? = nil) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetQueryResultsResponse {
        try await self.contract.getQueryResults(AmazonCloudWatchLogsContracts.API.Request.GetQueryResults(queryId: queryId, nextToken: nextToken, maxItems: maxItems))
    }

    public func getScheduledQuery(identifier: String) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetScheduledQueryResponse {
        try await self.contract.getScheduledQuery(AmazonCloudWatchLogsContracts.API.Request.GetScheduledQuery(identifier: identifier))
    }

    public func getScheduledQueryHistory(
        identifier: String,
        startTime: Int64,
        endTime: Int64,
        executionStatuses: [AmazonCloudWatchLogsContracts.API.Request.GetScheduledQueryHistory.ExecutionStatuses]? = nil,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetScheduledQueryHistoryResponse {
        try await self.contract.getScheduledQueryHistory(
            AmazonCloudWatchLogsContracts.API.Request.GetScheduledQueryHistory(
                identifier: identifier,
                startTime: startTime,
                endTime: endTime,
                executionStatuses: executionStatuses,
                maxResults: maxResults,
                nextToken: nextToken
            )
        )
    }

    public func getStorageTierPolicy() async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetStorageTierPolicyResponse {
        try await self.contract.getStorageTierPolicy(AmazonCloudWatchLogsContracts.API.Request.GetStorageTierPolicy())
    }

    public func getTransformer(logGroupIdentifier: String) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.GetTransformerResponse {
        try await self.contract.getTransformer(AmazonCloudWatchLogsContracts.API.Request.GetTransformer(logGroupIdentifier: logGroupIdentifier))
    }

    public func listAggregateLogGroupSummaries(
        groupBy: AmazonCloudWatchLogsContracts.API.Request.ListAggregateLogGroupSummaries.GroupBy,
        accountIdentifiers: [String]? = nil,
        includeLinkedAccounts: Bool? = nil,
        logGroupClass: AmazonCloudWatchLogsContracts.API.Request.ListAggregateLogGroupSummaries.LogGroupClass? = nil,
        logGroupNamePattern: String? = nil,
        dataSources: [Amazon.CloudWatchLogs.DataSourceFilter]? = nil,
        nextToken: String? = nil,
        limit: Int32? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.ListAggregateLogGroupSummariesResponse {
        try await self.contract.listAggregateLogGroupSummaries(
            AmazonCloudWatchLogsContracts.API.Request.ListAggregateLogGroupSummaries(
                groupBy: groupBy,
                accountIdentifiers: accountIdentifiers,
                includeLinkedAccounts: includeLinkedAccounts,
                logGroupClass: logGroupClass,
                logGroupNamePattern: logGroupNamePattern,
                dataSources: dataSources,
                nextToken: nextToken,
                limit: limit
            )
        )
    }

    public func listAnomalies(
        anomalyDetectorArn: String? = nil,
        suppressionState: AmazonCloudWatchLogsContracts.API.Request.ListAnomalies.SuppressionState? = nil,
        limit: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.ListAnomaliesResponse {
        try await self.contract.listAnomalies(
            AmazonCloudWatchLogsContracts.API.Request.ListAnomalies(anomalyDetectorArn: anomalyDetectorArn, suppressionState: suppressionState, limit: limit, nextToken: nextToken)
        )
    }

    public func listIntegrations(
        integrationNamePrefix: String? = nil,
        integrationType: String? = nil,
        integrationStatus: AmazonCloudWatchLogsContracts.API.Request.ListIntegrations.IntegrationStatus? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.ListIntegrationsResponse {
        try await self.contract.listIntegrations(
            AmazonCloudWatchLogsContracts.API.Request.ListIntegrations(integrationNamePrefix: integrationNamePrefix, integrationType: integrationType, integrationStatus: integrationStatus)
        )
    }

    public func listLogAnomalyDetectors(
        filterLogGroupArn: String? = nil,
        limit: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.ListLogAnomalyDetectorsResponse {
        try await self.contract.listLogAnomalyDetectors(AmazonCloudWatchLogsContracts.API.Request.ListLogAnomalyDetectors(filterLogGroupArn: filterLogGroupArn, limit: limit, nextToken: nextToken))
    }

    public func listLogGroups(
        logGroupNamePattern: String? = nil,
        logGroupClass: AmazonCloudWatchLogsContracts.API.Request.ListLogGroups.LogGroupClass? = nil,
        includeLinkedAccounts: Bool? = nil,
        accountIdentifiers: [String]? = nil,
        nextToken: String? = nil,
        limit: Int32? = nil,
        dataSources: [Amazon.CloudWatchLogs.DataSourceFilter]? = nil,
        fieldIndexNames: [String]? = nil,
        logGroupTags: [Amazon.CloudWatchLogs.TagFilter]? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.ListLogGroupsResponse {
        try await self.contract.listLogGroups(
            AmazonCloudWatchLogsContracts.API.Request.ListLogGroups(
                logGroupNamePattern: logGroupNamePattern,
                logGroupClass: logGroupClass,
                includeLinkedAccounts: includeLinkedAccounts,
                accountIdentifiers: accountIdentifiers,
                nextToken: nextToken,
                limit: limit,
                dataSources: dataSources,
                fieldIndexNames: fieldIndexNames,
                logGroupTags: logGroupTags
            )
        )
    }

    public func listLogGroupsForQuery(
        queryId: String,
        nextToken: String? = nil,
        maxResults: Int32? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.ListLogGroupsForQueryResponse {
        try await self.contract.listLogGroupsForQuery(AmazonCloudWatchLogsContracts.API.Request.ListLogGroupsForQuery(queryId: queryId, nextToken: nextToken, maxResults: maxResults))
    }

    public func listScheduledQueries(
        maxResults: Int32? = nil,
        nextToken: String? = nil,
        state: AmazonCloudWatchLogsContracts.API.Request.ListScheduledQueries.State? = nil,
        scheduleType: AmazonCloudWatchLogsContracts.API.Request.ListScheduledQueries.ScheduleType? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.ListScheduledQueriesResponse {
        try await self.contract.listScheduledQueries(
            AmazonCloudWatchLogsContracts.API.Request.ListScheduledQueries(maxResults: maxResults, nextToken: nextToken, state: state, scheduleType: scheduleType)
        )
    }

    public func listSourcesForS3TableIntegration(
        integrationArn: String,
        maxResults: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.ListSourcesForS3TableIntegrationResponse {
        try await self.contract.listSourcesForS3TableIntegration(
            AmazonCloudWatchLogsContracts.API.Request.ListSourcesForS3TableIntegration(integrationArn: integrationArn, maxResults: maxResults, nextToken: nextToken)
        )
    }

    public func listSyslogConfigurations(
        logGroupIdentifier: String? = nil,
        vpcEndpointId: String? = nil,
        nextToken: String? = nil,
        maxResults: Int32? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.ListSyslogConfigurationsResponse {
        try await self.contract.listSyslogConfigurations(
            AmazonCloudWatchLogsContracts.API.Request.ListSyslogConfigurations(logGroupIdentifier: logGroupIdentifier, vpcEndpointId: vpcEndpointId, nextToken: nextToken, maxResults: maxResults)
        )
    }

    public func listTagsForResource(resourceArn: String) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.ListTagsForResourceResponse {
        try await self.contract.listTagsForResource(AmazonCloudWatchLogsContracts.API.Request.ListTagsForResource(resourceArn: resourceArn))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func listTagsLogGroup(logGroupName: String) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.ListTagsLogGroupResponse {
        try await self.contract.listTagsLogGroup(AmazonCloudWatchLogsContracts.API.Request.ListTagsLogGroup(logGroupName: logGroupName))
    }

    public func putAccountPolicy(
        policyName: String,
        policyDocument: String,
        policyType: AmazonCloudWatchLogsContracts.API.Request.PutAccountPolicy.PolicyType,
        scope: String? = nil,
        selectionCriteria: String? = nil,
        dryRun: Bool? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutAccountPolicyResponse {
        try await self.contract.putAccountPolicy(
            AmazonCloudWatchLogsContracts.API.Request.PutAccountPolicy(
                policyName: policyName,
                policyDocument: policyDocument,
                policyType: policyType,
                scope: scope,
                selectionCriteria: selectionCriteria,
                dryRun: dryRun
            )
        )
    }

    public func putBearerTokenAuthentication(logGroupIdentifier: String, bearerTokenAuthenticationEnabled: Bool) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.putBearerTokenAuthentication(
            AmazonCloudWatchLogsContracts.API.Request.PutBearerTokenAuthentication(logGroupIdentifier: logGroupIdentifier, bearerTokenAuthenticationEnabled: bearerTokenAuthenticationEnabled)
        )
    }

    public func putDataProtectionPolicy(logGroupIdentifier: String, policyDocument: String) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutDataProtectionPolicyResponse {
        try await self.contract.putDataProtectionPolicy(AmazonCloudWatchLogsContracts.API.Request.PutDataProtectionPolicy(logGroupIdentifier: logGroupIdentifier, policyDocument: policyDocument))
    }

    public func putDeliveryDestination(
        name: String,
        outputFormat: AmazonCloudWatchLogsContracts.API.Request.PutDeliveryDestination.OutputFormat? = nil,
        deliveryDestinationConfiguration: Amazon.CloudWatchLogs.DeliveryDestinationConfiguration? = nil,
        deliveryDestinationType: AmazonCloudWatchLogsContracts.API.Request.PutDeliveryDestination.DeliveryDestinationType? = nil,
        roleArn: String? = nil,
        tags: [String: String]? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutDeliveryDestinationResponse {
        try await self.contract.putDeliveryDestination(
            AmazonCloudWatchLogsContracts.API.Request.PutDeliveryDestination(
                name: name,
                outputFormat: outputFormat,
                deliveryDestinationConfiguration: deliveryDestinationConfiguration,
                deliveryDestinationType: deliveryDestinationType,
                roleArn: roleArn,
                tags: tags
            )
        )
    }

    public func putDeliveryDestinationPolicy(
        deliveryDestinationName: String,
        deliveryDestinationPolicy: String
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutDeliveryDestinationPolicyResponse {
        try await self.contract.putDeliveryDestinationPolicy(
            AmazonCloudWatchLogsContracts.API.Request.PutDeliveryDestinationPolicy(deliveryDestinationName: deliveryDestinationName, deliveryDestinationPolicy: deliveryDestinationPolicy)
        )
    }

    public func putDeliverySource(
        name: String,
        resourceArn: String,
        logType: String,
        tags: [String: String]? = nil,
        deliverySourceConfiguration: [String: String]? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutDeliverySourceResponse {
        try await self.contract.putDeliverySource(
            AmazonCloudWatchLogsContracts.API.Request.PutDeliverySource(name: name, resourceArn: resourceArn, logType: logType, tags: tags, deliverySourceConfiguration: deliverySourceConfiguration)
        )
    }

    public func putDestination(
        destinationName: String,
        targetArn: String,
        roleArn: String,
        tags: [String: String]? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutDestinationResponse {
        try await self.contract.putDestination(AmazonCloudWatchLogsContracts.API.Request.PutDestination(destinationName: destinationName, targetArn: targetArn, roleArn: roleArn, tags: tags))
    }

    public func putDestinationPolicy(destinationName: String, accessPolicy: String, forceUpdate: Bool? = nil) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.putDestinationPolicy(
            AmazonCloudWatchLogsContracts.API.Request.PutDestinationPolicy(destinationName: destinationName, accessPolicy: accessPolicy, forceUpdate: forceUpdate)
        )
    }

    public func putIndexPolicy(logGroupIdentifier: String, policyDocument: String) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutIndexPolicyResponse {
        try await self.contract.putIndexPolicy(AmazonCloudWatchLogsContracts.API.Request.PutIndexPolicy(logGroupIdentifier: logGroupIdentifier, policyDocument: policyDocument))
    }

    public func putIntegration(
        integrationName: String,
        resourceConfig: Amazon.CloudWatchLogs.ResourceConfig
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutIntegrationResponse {
        try await self.contract.putIntegration(AmazonCloudWatchLogsContracts.API.Request.PutIntegration(integrationName: integrationName, resourceConfig: resourceConfig))
    }

    public func putLogEvents(
        logGroupName: String,
        logStreamName: String,
        logEvents: [Amazon.CloudWatchLogs.InputLogEvent],
        sequenceToken: String? = nil,
        entity: Amazon.CloudWatchLogs.Entity? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutLogEventsResponse {
        try await self.contract.putLogEvents(
            AmazonCloudWatchLogsContracts.API.Request.PutLogEvents(logGroupName: logGroupName, logStreamName: logStreamName, logEvents: logEvents, sequenceToken: sequenceToken, entity: entity)
        )
    }

    public func putLogGroupDeletionProtection(logGroupIdentifier: String, deletionProtectionEnabled: Bool) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.putLogGroupDeletionProtection(
            AmazonCloudWatchLogsContracts.API.Request.PutLogGroupDeletionProtection(logGroupIdentifier: logGroupIdentifier, deletionProtectionEnabled: deletionProtectionEnabled)
        )
    }

    public func putMetricFilter(
        logGroupName: String,
        filterName: String,
        filterPattern: String,
        metricTransformations: [Amazon.CloudWatchLogs.MetricTransformation],
        applyOnTransformedLogs: Bool? = nil,
        fieldSelectionCriteria: String? = nil,
        emitSystemFieldDimensions: [String]? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.putMetricFilter(
            AmazonCloudWatchLogsContracts.API.Request.PutMetricFilter(
                logGroupName: logGroupName,
                filterName: filterName,
                filterPattern: filterPattern,
                metricTransformations: metricTransformations,
                applyOnTransformedLogs: applyOnTransformedLogs,
                fieldSelectionCriteria: fieldSelectionCriteria,
                emitSystemFieldDimensions: emitSystemFieldDimensions
            )
        )
    }

    public func putQueryDefinition(
        name: String,
        queryString: String,
        queryLanguage: AmazonCloudWatchLogsContracts.API.Request.PutQueryDefinition.QueryLanguage? = nil,
        queryDefinitionId: String? = nil,
        logGroupNames: [String]? = nil,
        clientToken: String? = nil,
        parameters: [Amazon.CloudWatchLogs.QueryParameter]? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutQueryDefinitionResponse {
        try await self.contract.putQueryDefinition(
            AmazonCloudWatchLogsContracts.API.Request.PutQueryDefinition(
                name: name,
                queryString: queryString,
                queryLanguage: queryLanguage,
                queryDefinitionId: queryDefinitionId,
                logGroupNames: logGroupNames,
                clientToken: clientToken,
                parameters: parameters
            )
        )
    }

    public func putResourcePolicy(
        policyName: String? = nil,
        policyDocument: String? = nil,
        resourceArn: String? = nil,
        expectedRevisionId: String? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutResourcePolicyResponse {
        try await self.contract.putResourcePolicy(
            AmazonCloudWatchLogsContracts.API.Request.PutResourcePolicy(policyName: policyName, policyDocument: policyDocument, resourceArn: resourceArn, expectedRevisionId: expectedRevisionId)
        )
    }

    public func putRetentionPolicy(logGroupName: String, retentionInDays: Int32) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.putRetentionPolicy(AmazonCloudWatchLogsContracts.API.Request.PutRetentionPolicy(logGroupName: logGroupName, retentionInDays: retentionInDays))
    }

    public func putStorageTierPolicy(
        storageTier: AmazonCloudWatchLogsContracts.API.Request.PutStorageTierPolicy.StorageTier
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.PutStorageTierPolicyResponse {
        try await self.contract.putStorageTierPolicy(AmazonCloudWatchLogsContracts.API.Request.PutStorageTierPolicy(storageTier: storageTier))
    }

    public func putSubscriptionFilter(
        logGroupName: String,
        filterName: String,
        filterPattern: String,
        destinationArn: String? = nil,
        roleArn: String? = nil,
        distribution: AmazonCloudWatchLogsContracts.API.Request.PutSubscriptionFilter.Distribution? = nil,
        applyOnTransformedLogs: Bool? = nil,
        fieldSelectionCriteria: String? = nil,
        emitSystemFields: [String]? = nil,
        otlpDestination: Amazon.CloudWatchLogs.OtlpDestinationConfiguration? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.putSubscriptionFilter(
            AmazonCloudWatchLogsContracts.API.Request.PutSubscriptionFilter(
                logGroupName: logGroupName,
                filterName: filterName,
                filterPattern: filterPattern,
                destinationArn: destinationArn,
                roleArn: roleArn,
                distribution: distribution,
                applyOnTransformedLogs: applyOnTransformedLogs,
                fieldSelectionCriteria: fieldSelectionCriteria,
                emitSystemFields: emitSystemFields,
                otlpDestination: otlpDestination
            )
        )
    }

    public func putSyslogConfiguration(logGroupIdentifier: String, vpcEndpointId: String? = nil) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.putSyslogConfiguration(AmazonCloudWatchLogsContracts.API.Request.PutSyslogConfiguration(logGroupIdentifier: logGroupIdentifier, vpcEndpointId: vpcEndpointId))
    }

    public func putTransformer(logGroupIdentifier: String, transformerConfig: [Amazon.CloudWatchLogs.Processor]) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.putTransformer(AmazonCloudWatchLogsContracts.API.Request.PutTransformer(logGroupIdentifier: logGroupIdentifier, transformerConfig: transformerConfig))
    }

    public func startLiveTail(
        logGroupIdentifiers: [String],
        logStreamNames: [String]? = nil,
        logStreamNamePrefixes: [String]? = nil,
        logEventFilterPattern: String? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> HTTP.Stream<Amazon.CloudWatchLogs.StartLiveTailResponseStream, Amazon.CloudWatchLogs.Failure> {
        try await self.contract.startLiveTail(
            AmazonCloudWatchLogsContracts.API.Request.StartLiveTail(
                logGroupIdentifiers: logGroupIdentifiers,
                logStreamNames: logStreamNames,
                logStreamNamePrefixes: logStreamNamePrefixes,
                logEventFilterPattern: logEventFilterPattern
            )
        )
    }

    public func startQuery(
        startTime: Int64,
        endTime: Int64,
        queryString: String,
        queryLanguage: AmazonCloudWatchLogsContracts.API.Request.StartQuery.QueryLanguage? = nil,
        logGroupName: String? = nil,
        logGroupNames: [String]? = nil,
        logGroupIdentifiers: [String]? = nil,
        limit: Int32? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.StartQueryResponse {
        try await self.contract.startQuery(
            AmazonCloudWatchLogsContracts.API.Request.StartQuery(
                startTime: startTime,
                endTime: endTime,
                queryString: queryString,
                queryLanguage: queryLanguage,
                logGroupName: logGroupName,
                logGroupNames: logGroupNames,
                logGroupIdentifiers: logGroupIdentifiers,
                limit: limit
            )
        )
    }

    public func stopQuery(queryId: String) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.StopQueryResponse {
        try await self.contract.stopQuery(AmazonCloudWatchLogsContracts.API.Request.StopQuery(queryId: queryId))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func tagLogGroup(logGroupName: String, tags: [String: String]) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.tagLogGroup(AmazonCloudWatchLogsContracts.API.Request.TagLogGroup(logGroupName: logGroupName, tags: tags))
    }

    public func tagResource(resourceArn: String, tags: [String: String]) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.tagResource(AmazonCloudWatchLogsContracts.API.Request.TagResource(resourceArn: resourceArn, tags: tags))
    }

    public func testMetricFilter(filterPattern: String, logEventMessages: [String]) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.TestMetricFilterResponse {
        try await self.contract.testMetricFilter(AmazonCloudWatchLogsContracts.API.Request.TestMetricFilter(filterPattern: filterPattern, logEventMessages: logEventMessages))
    }

    public func testTransformer(
        transformerConfig: [Amazon.CloudWatchLogs.Processor],
        logEventMessages: [String]
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.TestTransformerResponse {
        try await self.contract.testTransformer(AmazonCloudWatchLogsContracts.API.Request.TestTransformer(transformerConfig: transformerConfig, logEventMessages: logEventMessages))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func untagLogGroup(logGroupName: String, tags: [String]) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.untagLogGroup(AmazonCloudWatchLogsContracts.API.Request.UntagLogGroup(logGroupName: logGroupName, tags: tags))
    }

    public func untagResource(resourceArn: String, tagKeys: [String]) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.untagResource(AmazonCloudWatchLogsContracts.API.Request.UntagResource(resourceArn: resourceArn, tagKeys: tagKeys))
    }

    public func updateAnomaly(
        anomalyDetectorArn: String,
        anomalyId: String? = nil,
        patternId: String? = nil,
        suppressionType: AmazonCloudWatchLogsContracts.API.Request.UpdateAnomaly.SuppressionType? = nil,
        suppressionPeriod: Amazon.CloudWatchLogs.SuppressionPeriod? = nil,
        baseline: Bool? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.updateAnomaly(
            AmazonCloudWatchLogsContracts.API.Request.UpdateAnomaly(
                anomalyDetectorArn: anomalyDetectorArn,
                anomalyId: anomalyId,
                patternId: patternId,
                suppressionType: suppressionType,
                suppressionPeriod: suppressionPeriod,
                baseline: baseline
            )
        )
    }

    public func updateDeliveryConfiguration(
        id: String,
        recordFields: [String]? = nil,
        fieldDelimiter: String? = nil,
        s3DeliveryConfiguration: Amazon.CloudWatchLogs.S3DeliveryConfiguration? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.updateDeliveryConfiguration(
            AmazonCloudWatchLogsContracts.API.Request.UpdateDeliveryConfiguration(id: id, recordFields: recordFields, fieldDelimiter: fieldDelimiter, s3DeliveryConfiguration: s3DeliveryConfiguration)
        )
    }

    public func updateLogAnomalyDetector(
        anomalyDetectorArn: String,
        enabled: Bool,
        evaluationFrequency: AmazonCloudWatchLogsContracts.API.Request.UpdateLogAnomalyDetector.EvaluationFrequency? = nil,
        filterPattern: String? = nil,
        anomalyVisibilityTime: Int64? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) {
        try await self.contract.updateLogAnomalyDetector(
            AmazonCloudWatchLogsContracts.API.Request.UpdateLogAnomalyDetector(
                anomalyDetectorArn: anomalyDetectorArn,
                enabled: enabled,
                evaluationFrequency: evaluationFrequency,
                filterPattern: filterPattern,
                anomalyVisibilityTime: anomalyVisibilityTime
            )
        )
    }

    public func updateLookupTable(
        lookupTableArn: String,
        description: String? = nil,
        tableBody: String? = nil,
        queryId: String? = nil,
        kmsKeyId: String? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.UpdateLookupTableResponse {
        try await self.contract.updateLookupTable(
            AmazonCloudWatchLogsContracts.API.Request.UpdateLookupTable(lookupTableArn: lookupTableArn, description: description, tableBody: tableBody, queryId: queryId, kmsKeyId: kmsKeyId)
        )
    }

    public func updateScheduledQuery(
        identifier: String,
        queryLanguage: AmazonCloudWatchLogsContracts.API.Request.UpdateScheduledQuery.QueryLanguage,
        queryString: String,
        scheduleExpression: String,
        executionRoleArn: String,
        description: String? = nil,
        logGroupIdentifiers: [String]? = nil,
        timezone: String? = nil,
        startTimeOffset: Int64? = nil,
        endTimeOffset: Int64? = nil,
        destinationConfiguration: Amazon.CloudWatchLogs.DestinationConfiguration? = nil,
        scheduleStartTime: Int64? = nil,
        scheduleEndTime: Int64? = nil,
        state: AmazonCloudWatchLogsContracts.API.Request.UpdateScheduledQuery.State? = nil
    ) async throws(Amazon.CloudWatchLogs.Failure) -> Amazon.CloudWatchLogs.UpdateScheduledQueryResponse {
        try await self.contract.updateScheduledQuery(
            AmazonCloudWatchLogsContracts.API.Request.UpdateScheduledQuery(
                identifier: identifier,
                queryLanguage: queryLanguage,
                queryString: queryString,
                scheduleExpression: scheduleExpression,
                executionRoleArn: executionRoleArn,
                description: description,
                logGroupIdentifiers: logGroupIdentifiers,
                timezone: timezone,
                startTimeOffset: startTimeOffset,
                endTimeOffset: endTimeOffset,
                destinationConfiguration: destinationConfiguration,
                scheduleStartTime: scheduleStartTime,
                scheduleEndTime: scheduleEndTime,
                state: state
            )
        )
    }
}
