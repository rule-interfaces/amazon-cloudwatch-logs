#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_CloudWatch_Logs
    import Benchmark
    import JSON
    import Testing

    extension Allocations {
        static let answers = Amazon.CloudWatchLogs.API(
            associateKmsKey: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            associateSourceToS3TableIntegration: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            cancelExportTask: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            cancelImportTask: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            createDelivery: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            createExportTask: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            createImportTask: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            createLogAnomalyDetector: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            createLogGroup: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            createLogStream: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            createLookupTable: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            createScheduledQuery: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            deleteAccountPolicy: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            deleteDataProtectionPolicy: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            deleteDelivery: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            deleteDeliveryDestination: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            deleteDeliveryDestinationPolicy: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            deleteDeliverySource: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            deleteDestination: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            deleteIndexPolicy: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            deleteIntegration: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            deleteLogAnomalyDetector: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            deleteLogGroup: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            deleteLogStream: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            deleteLookupTable: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            deleteMetricFilter: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            deleteQueryDefinition: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            deleteResourcePolicy: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            deleteRetentionPolicy: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            deleteScheduledQuery: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            deleteSubscriptionFilter: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            deleteSyslogConfiguration: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            deleteTransformer: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            describeAccountPolicies: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            describeConfigurationTemplates: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            describeDeliveries: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            describeDeliveryDestinations: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            describeDeliverySources: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            describeDestinations: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            describeExportTasks: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            describeFieldIndexes: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            describeImportTaskBatches: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            describeImportTasks: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            describeIndexPolicies: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            describeLogGroups: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            describeLogStreams: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            describeLookupTables: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            describeMetricFilters: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            describeQueries: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            describeQueryDefinitions: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            describeResourcePolicies: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            describeSubscriptionFilters: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            disassociateKmsKey: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            disassociateSourceFromS3TableIntegration: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            filterLogEvents: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            getDataProtectionPolicy: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            getDelivery: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            getDeliveryDestination: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            getDeliveryDestinationPolicy: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            getDeliverySource: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            getIntegration: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            getLogAnomalyDetector: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            getLogEvents: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            getLogFields: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            getLogGroupFields: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            getLogObject: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            getLogRecord: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            getLookupTable: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            getQueryResults: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            getScheduledQuery: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            getScheduledQueryHistory: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            getStorageTierPolicy: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            getTransformer: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            listAggregateLogGroupSummaries: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            listAnomalies: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            listIntegrations: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            listLogAnomalyDetectors: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            listLogGroups: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            listLogGroupsForQuery: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            listScheduledQueries: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            listSourcesForS3TableIntegration: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            listSyslogConfigurations: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            listTagsForResource: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            listTagsLogGroup: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            putAccountPolicy: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            putBearerTokenAuthentication: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            putDataProtectionPolicy: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            putDeliveryDestination: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            putDeliveryDestinationPolicy: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            putDeliverySource: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            putDestination: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            putDestinationPolicy: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            putIndexPolicy: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            putIntegration: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            putLogEvents: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            putLogGroupDeletionProtection: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            putMetricFilter: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            putQueryDefinition: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            putResourcePolicy: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            putRetentionPolicy: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            putStorageTierPolicy: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            putSubscriptionFilter: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            putSyslogConfiguration: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            putTransformer: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            startLiveTail: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            startQuery: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            stopQuery: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            tagLogGroup: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            tagResource: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            testMetricFilter: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            testTransformer: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            untagLogGroup: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            untagResource: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            updateAnomaly: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            updateDeliveryConfiguration: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            updateLogAnomalyDetector: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            updateLookupTable: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable },
            updateScheduledQuery: { _ throws(Amazon.CloudWatchLogs.Failure) in throw .unreachable }
        )

        static let path = Amazon.CloudWatchLogs.Path(answers)

        @Test
        func `Start of the chain of calls`() {
            let answers = Self.answers
            Self.record("Amazon.CloudWatchLogs.Path.init(_:)", expected: 0) { Benchmark.consume(Amazon.CloudWatchLogs.Path(answers)) }
        }

        // CEILING: a request of many members, or one with a list, takes its memory from the heap; the others allocate nothing.
        @Test(.timeLimit(.minutes(1)))
        func `Calls of the chain, part 1`() async {
            let path = Self.path
            await Self.record("Amazon.CloudWatchLogs.Path.associateKmsKey(kmsKeyId:logGroupName:resourceIdentifier:)", expected: 0) {
                do { Benchmark.consume(try await path.associateKmsKey(kmsKeyId: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.associateSourceToS3TableIntegration(integrationArn:dataSource:)", expected: 0) {
                do { Benchmark.consume(try await path.associateSourceToS3TableIntegration(integrationArn: "value", dataSource: .init(name: "value"))) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.cancelExportTask(taskId:)", expected: 0) {
                do { Benchmark.consume(try await path.cancelExportTask(taskId: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.cancelImportTask(importId:)", expected: 0) {
                do { Benchmark.consume(try await path.cancelImportTask(importId: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.createDelivery(deliverySourceName:deliveryDestinationArn:recordFields:fieldDelimiter:s3DeliveryConfiguration:tags:)", expected: 1) {
                do { Benchmark.consume(try await path.createDelivery(deliverySourceName: "value", deliveryDestinationArn: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.createExportTask(logGroupName:from:to:destination:taskName:logStreamNamePrefix:destinationPrefix:)", expected: 1) {
                do { Benchmark.consume(try await path.createExportTask(logGroupName: "value", from: 0, to: 0, destination: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.createImportTask(importSourceArn:importRoleArn:importFilter:)", expected: 0) {
                do { Benchmark.consume(try await path.createImportTask(importSourceArn: "value", importRoleArn: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.createLogAnomalyDetector(logGroupArnList:detectorName:evaluationFrequency:filterPattern:kmsKeyId:anomalyVisibilityTime:tags:)", expected: 1) {
                do { Benchmark.consume(try await path.createLogAnomalyDetector(logGroupArnList: ["value"])) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.createLogGroup(logGroupName:kmsKeyId:tags:logGroupClass:deletionProtectionEnabled:)", expected: 0) {
                do { Benchmark.consume(try await path.createLogGroup(logGroupName: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.createLogStream(logGroupName:logStreamName:)", expected: 0) {
                do { Benchmark.consume(try await path.createLogStream(logGroupName: "value", logStreamName: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.createLookupTable(lookupTableName:description:tableBody:queryId:kmsKeyId:tags:)", expected: 0) {
                do { Benchmark.consume(try await path.createLookupTable(lookupTableName: "value")) } catch {}
            }
            await Self.record(
                "Amazon.CloudWatchLogs.Path.createScheduledQuery(name:queryLanguage:queryString:scheduleExpression:executionRoleArn:description:logGroupIdentifiers:timezone:startTimeOffset:endTimeOffset:destinationConfiguration:scheduleStartTime:scheduleEndTime:state:tags:)",
                expected: 2
            ) {
                do {
                    Benchmark.consume(try await path.createScheduledQuery(name: "value", queryLanguage: .other("value"), queryString: "value", scheduleExpression: "value", executionRoleArn: "value"))
                } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.deleteAccountPolicy(policyName:policyType:dryRun:)", expected: 0) {
                do { Benchmark.consume(try await path.deleteAccountPolicy(policyName: "value", policyType: .other("value"))) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.deleteDataProtectionPolicy(logGroupIdentifier:)", expected: 0) {
                do { Benchmark.consume(try await path.deleteDataProtectionPolicy(logGroupIdentifier: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.deleteDelivery(id:)", expected: 0) {
                do { Benchmark.consume(try await path.deleteDelivery(id: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.deleteDeliveryDestination(name:)", expected: 0) {
                do { Benchmark.consume(try await path.deleteDeliveryDestination(name: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.deleteDeliveryDestinationPolicy(deliveryDestinationName:)", expected: 0) {
                do { Benchmark.consume(try await path.deleteDeliveryDestinationPolicy(deliveryDestinationName: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.deleteDeliverySource(name:)", expected: 0) {
                do { Benchmark.consume(try await path.deleteDeliverySource(name: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.deleteDestination(destinationName:)", expected: 0) {
                do { Benchmark.consume(try await path.deleteDestination(destinationName: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.deleteIndexPolicy(logGroupIdentifier:)", expected: 0) {
                do { Benchmark.consume(try await path.deleteIndexPolicy(logGroupIdentifier: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.deleteIntegration(integrationName:force:)", expected: 0) {
                do { Benchmark.consume(try await path.deleteIntegration(integrationName: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.deleteLogAnomalyDetector(anomalyDetectorArn:)", expected: 0) {
                do { Benchmark.consume(try await path.deleteLogAnomalyDetector(anomalyDetectorArn: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.deleteLogGroup(logGroupName:)", expected: 0) {
                do { Benchmark.consume(try await path.deleteLogGroup(logGroupName: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.deleteLogStream(logGroupName:logStreamName:)", expected: 0) {
                do { Benchmark.consume(try await path.deleteLogStream(logGroupName: "value", logStreamName: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.deleteLookupTable(lookupTableArn:)", expected: 0) {
                do { Benchmark.consume(try await path.deleteLookupTable(lookupTableArn: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.deleteMetricFilter(logGroupName:filterName:)", expected: 0) {
                do { Benchmark.consume(try await path.deleteMetricFilter(logGroupName: "value", filterName: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.deleteQueryDefinition(queryDefinitionId:)", expected: 0) {
                do { Benchmark.consume(try await path.deleteQueryDefinition(queryDefinitionId: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.deleteResourcePolicy(policyName:resourceArn:expectedRevisionId:)", expected: 0) {
                do { Benchmark.consume(try await path.deleteResourcePolicy()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.deleteRetentionPolicy(logGroupName:)", expected: 0) {
                do { Benchmark.consume(try await path.deleteRetentionPolicy(logGroupName: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.deleteScheduledQuery(identifier:)", expected: 0) {
                do { Benchmark.consume(try await path.deleteScheduledQuery(identifier: "value")) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Calls of the chain, part 2`() async {
            let path = Self.path
            await Self.record("Amazon.CloudWatchLogs.Path.deleteSubscriptionFilter(logGroupName:filterName:)", expected: 0) {
                do { Benchmark.consume(try await path.deleteSubscriptionFilter(logGroupName: "value", filterName: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.deleteSyslogConfiguration(logGroupIdentifier:vpcEndpointId:)", expected: 0) {
                do { Benchmark.consume(try await path.deleteSyslogConfiguration(logGroupIdentifier: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.deleteTransformer(logGroupIdentifier:)", expected: 0) {
                do { Benchmark.consume(try await path.deleteTransformer(logGroupIdentifier: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.describeAccountPolicies(policyType:policyName:accountIdentifiers:nextToken:)", expected: 0) {
                do { Benchmark.consume(try await path.describeAccountPolicies(policyType: .other("value"))) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.describeConfigurationTemplates(service:logTypes:resourceTypes:deliveryDestinationTypes:nextToken:limit:)", expected: 0) {
                do { Benchmark.consume(try await path.describeConfigurationTemplates()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.describeDeliveries(nextToken:limit:deliverySourceNames:)", expected: 0) {
                do { Benchmark.consume(try await path.describeDeliveries()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.describeDeliveryDestinations(nextToken:limit:names:)", expected: 0) {
                do { Benchmark.consume(try await path.describeDeliveryDestinations()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.describeDeliverySources(nextToken:limit:resourceArns:)", expected: 0) {
                do { Benchmark.consume(try await path.describeDeliverySources()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.describeDestinations(destinationNamePrefix:nextToken:limit:)", expected: 0) {
                do { Benchmark.consume(try await path.describeDestinations()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.describeExportTasks(taskId:statusCode:nextToken:limit:)", expected: 0) {
                do { Benchmark.consume(try await path.describeExportTasks()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.describeFieldIndexes(logGroupIdentifiers:indexCategories:nextToken:)", expected: 0) {
                do { Benchmark.consume(try await path.describeFieldIndexes(logGroupIdentifiers: ["value"])) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.describeImportTaskBatches(importId:batchImportStatus:limit:nextToken:)", expected: 0) {
                do { Benchmark.consume(try await path.describeImportTaskBatches(importId: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.describeImportTasks(importId:importStatus:importSourceArn:limit:nextToken:)", expected: 0) {
                do { Benchmark.consume(try await path.describeImportTasks()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.describeIndexPolicies(logGroupIdentifiers:nextToken:)", expected: 0) {
                do { Benchmark.consume(try await path.describeIndexPolicies(logGroupIdentifiers: ["value"])) } catch {}
            }
            await Self.record(
                "Amazon.CloudWatchLogs.Path.describeLogGroups(accountIdentifiers:logGroupNamePrefix:logGroupNamePattern:nextToken:limit:includeLinkedAccounts:logGroupClass:logGroupIdentifiers:)",
                expected: 0
            ) {
                do { Benchmark.consume(try await path.describeLogGroups()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.describeLogStreams(logGroupName:logGroupIdentifier:logStreamNamePrefix:orderBy:descending:nextToken:limit:)", expected: 1) {
                do { Benchmark.consume(try await path.describeLogStreams()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.describeLookupTables(lookupTableNamePrefix:maxResults:nextToken:)", expected: 0) {
                do { Benchmark.consume(try await path.describeLookupTables()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.describeMetricFilters(logGroupName:filterNamePrefix:nextToken:limit:metricName:metricNamespace:)", expected: 0) {
                do { Benchmark.consume(try await path.describeMetricFilters()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.describeQueries(logGroupName:status:maxResults:nextToken:queryLanguage:)", expected: 0) {
                do { Benchmark.consume(try await path.describeQueries()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.describeQueryDefinitions(queryLanguage:queryDefinitionNamePrefix:maxResults:nextToken:)", expected: 0) {
                do { Benchmark.consume(try await path.describeQueryDefinitions()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.describeResourcePolicies(nextToken:limit:resourceArn:policyScope:)", expected: 0) {
                do { Benchmark.consume(try await path.describeResourcePolicies()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.describeSubscriptionFilters(logGroupName:filterNamePrefix:nextToken:limit:)", expected: 0) {
                do { Benchmark.consume(try await path.describeSubscriptionFilters(logGroupName: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.disassociateKmsKey(logGroupName:resourceIdentifier:)", expected: 0) {
                do { Benchmark.consume(try await path.disassociateKmsKey()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.disassociateSourceFromS3TableIntegration(identifier:)", expected: 0) {
                do { Benchmark.consume(try await path.disassociateSourceFromS3TableIntegration(identifier: "value")) } catch {}
            }
            await Self.record(
                "Amazon.CloudWatchLogs.Path.filterLogEvents(logGroupName:logGroupIdentifier:logStreamNames:logStreamNamePrefix:startTime:endTime:filterPattern:nextToken:limit:startFromHead:interleaved:unmask:)",
                expected: 1
            ) {
                do { Benchmark.consume(try await path.filterLogEvents()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.getDataProtectionPolicy(logGroupIdentifier:)", expected: 0) {
                do { Benchmark.consume(try await path.getDataProtectionPolicy(logGroupIdentifier: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.getDelivery(id:)", expected: 0) {
                do { Benchmark.consume(try await path.getDelivery(id: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.getDeliveryDestination(name:)", expected: 0) {
                do { Benchmark.consume(try await path.getDeliveryDestination(name: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.getDeliveryDestinationPolicy(deliveryDestinationName:)", expected: 0) {
                do { Benchmark.consume(try await path.getDeliveryDestinationPolicy(deliveryDestinationName: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.getDeliverySource(name:)", expected: 0) {
                do { Benchmark.consume(try await path.getDeliverySource(name: "value")) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Calls of the chain, part 3`() async {
            let path = Self.path
            await Self.record("Amazon.CloudWatchLogs.Path.getIntegration(integrationName:)", expected: 0) {
                do { Benchmark.consume(try await path.getIntegration(integrationName: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.getLogAnomalyDetector(anomalyDetectorArn:)", expected: 0) {
                do { Benchmark.consume(try await path.getLogAnomalyDetector(anomalyDetectorArn: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.getLogEvents(logStreamName:logGroupName:logGroupIdentifier:startTime:endTime:nextToken:limit:startFromHead:unmask:)", expected: 1) {
                do { Benchmark.consume(try await path.getLogEvents(logStreamName: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.getLogFields(dataSourceName:dataSourceType:)", expected: 0) {
                do { Benchmark.consume(try await path.getLogFields(dataSourceName: "value", dataSourceType: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.getLogGroupFields(logGroupName:time:logGroupIdentifier:)", expected: 0) {
                do { Benchmark.consume(try await path.getLogGroupFields()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.getLogObject(logObjectPointer:unmask:)", expected: 0) {
                do { Benchmark.consume(try await path.getLogObject(logObjectPointer: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.getLogRecord(logRecordPointer:unmask:)", expected: 0) {
                do { Benchmark.consume(try await path.getLogRecord(logRecordPointer: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.getLookupTable(lookupTableArn:)", expected: 0) {
                do { Benchmark.consume(try await path.getLookupTable(lookupTableArn: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.getQueryResults(queryId:nextToken:maxItems:)", expected: 0) {
                do { Benchmark.consume(try await path.getQueryResults(queryId: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.getScheduledQuery(identifier:)", expected: 0) {
                do { Benchmark.consume(try await path.getScheduledQuery(identifier: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.getScheduledQueryHistory(identifier:startTime:endTime:executionStatuses:maxResults:nextToken:)", expected: 1) {
                do { Benchmark.consume(try await path.getScheduledQueryHistory(identifier: "value", startTime: 0, endTime: 0)) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.getStorageTierPolicy()", expected: 0) {
                do { Benchmark.consume(try await path.getStorageTierPolicy()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.getTransformer(logGroupIdentifier:)", expected: 0) {
                do { Benchmark.consume(try await path.getTransformer(logGroupIdentifier: "value")) } catch {}
            }
            await Self.record(
                "Amazon.CloudWatchLogs.Path.listAggregateLogGroupSummaries(groupBy:accountIdentifiers:includeLinkedAccounts:logGroupClass:logGroupNamePattern:dataSources:nextToken:limit:)",
                expected: 1
            ) {
                do { Benchmark.consume(try await path.listAggregateLogGroupSummaries(groupBy: .other("value"))) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.listAnomalies(anomalyDetectorArn:suppressionState:limit:nextToken:)", expected: 0) {
                do { Benchmark.consume(try await path.listAnomalies()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.listIntegrations(integrationNamePrefix:integrationType:integrationStatus:)", expected: 0) {
                do { Benchmark.consume(try await path.listIntegrations()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.listLogAnomalyDetectors(filterLogGroupArn:limit:nextToken:)", expected: 0) {
                do { Benchmark.consume(try await path.listLogAnomalyDetectors()) } catch {}
            }
            await Self.record(
                "Amazon.CloudWatchLogs.Path.listLogGroups(logGroupNamePattern:logGroupClass:includeLinkedAccounts:accountIdentifiers:nextToken:limit:dataSources:fieldIndexNames:logGroupTags:)",
                expected: 1
            ) {
                do { Benchmark.consume(try await path.listLogGroups()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.listLogGroupsForQuery(queryId:nextToken:maxResults:)", expected: 0) {
                do { Benchmark.consume(try await path.listLogGroupsForQuery(queryId: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.listScheduledQueries(maxResults:nextToken:state:scheduleType:)", expected: 0) {
                do { Benchmark.consume(try await path.listScheduledQueries()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.listSourcesForS3TableIntegration(integrationArn:maxResults:nextToken:)", expected: 0) {
                do { Benchmark.consume(try await path.listSourcesForS3TableIntegration(integrationArn: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.listSyslogConfigurations(logGroupIdentifier:vpcEndpointId:nextToken:maxResults:)", expected: 0) {
                do { Benchmark.consume(try await path.listSyslogConfigurations()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.listTagsForResource(resourceArn:)", expected: 0) {
                do { Benchmark.consume(try await path.listTagsForResource(resourceArn: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.listTagsLogGroup(logGroupName:)", expected: 0) {
                do { Benchmark.consume(try await path.listTagsLogGroup(logGroupName: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.putAccountPolicy(policyName:policyDocument:policyType:scope:selectionCriteria:dryRun:)", expected: 1) {
                do { Benchmark.consume(try await path.putAccountPolicy(policyName: "value", policyDocument: "value", policyType: .other("value"))) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.putBearerTokenAuthentication(logGroupIdentifier:bearerTokenAuthenticationEnabled:)", expected: 0) {
                do { Benchmark.consume(try await path.putBearerTokenAuthentication(logGroupIdentifier: "value", bearerTokenAuthenticationEnabled: false)) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.putDataProtectionPolicy(logGroupIdentifier:policyDocument:)", expected: 0) {
                do { Benchmark.consume(try await path.putDataProtectionPolicy(logGroupIdentifier: "value", policyDocument: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.putDeliveryDestination(name:outputFormat:deliveryDestinationConfiguration:deliveryDestinationType:roleArn:tags:)", expected: 1) {
                do { Benchmark.consume(try await path.putDeliveryDestination(name: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.putDeliveryDestinationPolicy(deliveryDestinationName:deliveryDestinationPolicy:)", expected: 0) {
                do { Benchmark.consume(try await path.putDeliveryDestinationPolicy(deliveryDestinationName: "value", deliveryDestinationPolicy: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.putDeliverySource(name:resourceArn:logType:tags:deliverySourceConfiguration:)", expected: 1) {
                do { Benchmark.consume(try await path.putDeliverySource(name: "value", resourceArn: "value", logType: "value")) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Calls of the chain, part 4`() async {
            let path = Self.path
            await Self.record("Amazon.CloudWatchLogs.Path.putDestination(destinationName:targetArn:roleArn:tags:)", expected: 0) {
                do { Benchmark.consume(try await path.putDestination(destinationName: "value", targetArn: "value", roleArn: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.putDestinationPolicy(destinationName:accessPolicy:forceUpdate:)", expected: 0) {
                do { Benchmark.consume(try await path.putDestinationPolicy(destinationName: "value", accessPolicy: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.putIndexPolicy(logGroupIdentifier:policyDocument:)", expected: 0) {
                do { Benchmark.consume(try await path.putIndexPolicy(logGroupIdentifier: "value", policyDocument: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.putIntegration(integrationName:resourceConfig:)", expected: 0) {
                do { Benchmark.consume(try await path.putIntegration(integrationName: "value", resourceConfig: .other(.object([])))) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.putLogEvents(logGroupName:logStreamName:logEvents:sequenceToken:entity:)", expected: 1) {
                do { Benchmark.consume(try await path.putLogEvents(logGroupName: "value", logStreamName: "value", logEvents: [])) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.putLogGroupDeletionProtection(logGroupIdentifier:deletionProtectionEnabled:)", expected: 0) {
                do { Benchmark.consume(try await path.putLogGroupDeletionProtection(logGroupIdentifier: "value", deletionProtectionEnabled: false)) } catch {}
            }
            await Self.record(
                "Amazon.CloudWatchLogs.Path.putMetricFilter(logGroupName:filterName:filterPattern:metricTransformations:applyOnTransformedLogs:fieldSelectionCriteria:emitSystemFieldDimensions:)",
                expected: 0
            ) {
                do { Benchmark.consume(try await path.putMetricFilter(logGroupName: "value", filterName: "value", filterPattern: "value", metricTransformations: [])) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.putQueryDefinition(name:queryString:queryLanguage:queryDefinitionId:logGroupNames:clientToken:parameters:)", expected: 1) {
                do { Benchmark.consume(try await path.putQueryDefinition(name: "value", queryString: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.putResourcePolicy(policyName:policyDocument:resourceArn:expectedRevisionId:)", expected: 1) {
                do { Benchmark.consume(try await path.putResourcePolicy()) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.putRetentionPolicy(logGroupName:retentionInDays:)", expected: 0) {
                do { Benchmark.consume(try await path.putRetentionPolicy(logGroupName: "value", retentionInDays: 0)) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.putStorageTierPolicy(storageTier:)", expected: 0) {
                do { Benchmark.consume(try await path.putStorageTierPolicy(storageTier: .other("value"))) } catch {}
            }
            await Self.record(
                "Amazon.CloudWatchLogs.Path.putSubscriptionFilter(logGroupName:filterName:filterPattern:destinationArn:roleArn:distribution:applyOnTransformedLogs:fieldSelectionCriteria:emitSystemFields:otlpDestination:)",
                expected: 2
            ) {
                do { Benchmark.consume(try await path.putSubscriptionFilter(logGroupName: "value", filterName: "value", filterPattern: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.putSyslogConfiguration(logGroupIdentifier:vpcEndpointId:)", expected: 0) {
                do { Benchmark.consume(try await path.putSyslogConfiguration(logGroupIdentifier: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.putTransformer(logGroupIdentifier:transformerConfig:)", expected: 0) {
                do { Benchmark.consume(try await path.putTransformer(logGroupIdentifier: "value", transformerConfig: [])) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.startLiveTail(logGroupIdentifiers:logStreamNames:logStreamNamePrefixes:logEventFilterPattern:)", expected: 0) {
                do { Benchmark.consume(try await path.startLiveTail(logGroupIdentifiers: ["value"])) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.startQuery(startTime:endTime:queryString:queryLanguage:logGroupName:logGroupNames:logGroupIdentifiers:limit:)", expected: 0) {
                do { Benchmark.consume(try await path.startQuery(startTime: 0, endTime: 0, queryString: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.stopQuery(queryId:)", expected: 0) {
                do { Benchmark.consume(try await path.stopQuery(queryId: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.tagLogGroup(logGroupName:tags:)", expected: 1) {
                do { Benchmark.consume(try await path.tagLogGroup(logGroupName: "value", tags: ["key": "value"])) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.tagResource(resourceArn:tags:)", expected: 1) {
                do { Benchmark.consume(try await path.tagResource(resourceArn: "value", tags: ["key": "value"])) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.testMetricFilter(filterPattern:logEventMessages:)", expected: 0) {
                do { Benchmark.consume(try await path.testMetricFilter(filterPattern: "value", logEventMessages: ["value"])) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.testTransformer(transformerConfig:logEventMessages:)", expected: 0) {
                do { Benchmark.consume(try await path.testTransformer(transformerConfig: [], logEventMessages: ["value"])) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.untagLogGroup(logGroupName:tags:)", expected: 0) {
                do { Benchmark.consume(try await path.untagLogGroup(logGroupName: "value", tags: ["value"])) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.untagResource(resourceArn:tagKeys:)", expected: 0) {
                do { Benchmark.consume(try await path.untagResource(resourceArn: "value", tagKeys: ["value"])) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.updateAnomaly(anomalyDetectorArn:anomalyId:patternId:suppressionType:suppressionPeriod:baseline:)", expected: 1) {
                do { Benchmark.consume(try await path.updateAnomaly(anomalyDetectorArn: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.updateDeliveryConfiguration(id:recordFields:fieldDelimiter:s3DeliveryConfiguration:)", expected: 0) {
                do { Benchmark.consume(try await path.updateDeliveryConfiguration(id: "value")) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.updateLogAnomalyDetector(anomalyDetectorArn:enabled:evaluationFrequency:filterPattern:anomalyVisibilityTime:)", expected: 0) {
                do { Benchmark.consume(try await path.updateLogAnomalyDetector(anomalyDetectorArn: "value", enabled: false)) } catch {}
            }
            await Self.record("Amazon.CloudWatchLogs.Path.updateLookupTable(lookupTableArn:description:tableBody:queryId:kmsKeyId:)", expected: 0) {
                do { Benchmark.consume(try await path.updateLookupTable(lookupTableArn: "value")) } catch {}
            }
            await Self.record(
                "Amazon.CloudWatchLogs.Path.updateScheduledQuery(identifier:queryLanguage:queryString:scheduleExpression:executionRoleArn:description:logGroupIdentifiers:timezone:startTimeOffset:endTimeOffset:destinationConfiguration:scheduleStartTime:scheduleEndTime:state:)",
                expected: 3
            ) {
                do {
                    Benchmark.consume(
                        try await path.updateScheduledQuery(identifier: "value", queryLanguage: .other("value"), queryString: "value", scheduleExpression: "value", executionRoleArn: "value")
                    )
                } catch {}
            }
        }
    }
#endif
