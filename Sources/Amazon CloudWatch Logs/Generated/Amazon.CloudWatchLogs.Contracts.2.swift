public import Amazon_CloudWatchLogs_Types
import Coder_Macros
public import JSON
public import JSON_Macros

extension AmazonCloudWatchLogsContracts.API {
    public enum Request {}
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociateKmsKey: Hashable, Sendable, JSON.Coded {
        @Named("kmsKeyId")
        public var kmsKeyId: String
        @Named("logGroupName")
        public var logGroupName: String?
        @Named("resourceIdentifier")
        public var resourceIdentifier: String?

        public init(kmsKeyId: String, logGroupName: String? = nil, resourceIdentifier: String? = nil) {
            self.kmsKeyId = kmsKeyId
            self.logGroupName = logGroupName
            self.resourceIdentifier = resourceIdentifier
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociateSourceToS3TableIntegration: Hashable, Sendable, JSON.Coded {
        @Named("integrationArn")
        public var integrationArn: String
        @Named("dataSource")
        public var dataSource: Amazon.CloudWatchLogs.DataSource

        public init(integrationArn: String, dataSource: Amazon.CloudWatchLogs.DataSource) {
            self.integrationArn = integrationArn
            self.dataSource = dataSource
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelExportTask: Hashable, Sendable, JSON.Coded {
        @Named("taskId")
        public var taskId: String

        public init(taskId: String) {
            self.taskId = taskId
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelImportTask: Hashable, Sendable, JSON.Coded {
        @Named("importId")
        public var importId: String

        public init(importId: String) {
            self.importId = importId
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDelivery: Hashable, Sendable, JSON.Coded {
        @Named("deliverySourceName")
        public var deliverySourceName: String
        @Named("deliveryDestinationArn")
        public var deliveryDestinationArn: String
        @Named("recordFields")
        public var recordFields: [String]?
        @Named("fieldDelimiter")
        public var fieldDelimiter: String?
        @Named("s3DeliveryConfiguration")
        public var s3DeliveryConfiguration: Amazon.CloudWatchLogs.S3DeliveryConfiguration?
        public var tags: [String: String]?

        public init(
            deliverySourceName: String,
            deliveryDestinationArn: String,
            recordFields: [String]? = nil,
            fieldDelimiter: String? = nil,
            s3DeliveryConfiguration: Amazon.CloudWatchLogs.S3DeliveryConfiguration? = nil,
            tags: [String: String]? = nil
        ) {
            self.deliverySourceName = deliverySourceName
            self.deliveryDestinationArn = deliveryDestinationArn
            self.recordFields = recordFields
            self.fieldDelimiter = fieldDelimiter
            self.s3DeliveryConfiguration = s3DeliveryConfiguration
            self.tags = tags
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateExportTask: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String
        public var from: Int64
        public var to: Int64
        public var destination: String
        @Named("taskName")
        public var taskName: String?
        @Named("logStreamNamePrefix")
        public var logStreamNamePrefix: String?
        @Named("destinationPrefix")
        public var destinationPrefix: String?

        public init(logGroupName: String, from: Int64, to: Int64, destination: String, taskName: String? = nil, logStreamNamePrefix: String? = nil, destinationPrefix: String? = nil) {
            self.logGroupName = logGroupName
            self.from = from
            self.to = to
            self.destination = destination
            self.taskName = taskName
            self.logStreamNamePrefix = logStreamNamePrefix
            self.destinationPrefix = destinationPrefix
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateImportTask: Hashable, Sendable, JSON.Coded {
        @Named("importSourceArn")
        public var importSourceArn: String
        @Named("importRoleArn")
        public var importRoleArn: String
        @Named("importFilter")
        public var importFilter: Amazon.CloudWatchLogs.ImportFilter?

        public init(importSourceArn: String, importRoleArn: String, importFilter: Amazon.CloudWatchLogs.ImportFilter? = nil) {
            self.importSourceArn = importSourceArn
            self.importRoleArn = importRoleArn
            self.importFilter = importFilter
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateLogAnomalyDetector: Hashable, Sendable, JSON.Coded {
        @Named("logGroupArnList")
        public var logGroupArnList: [String]
        @Named("detectorName")
        public var detectorName: String?
        @Named("evaluationFrequency")
        public var evaluationFrequency: AmazonCloudWatchLogsContracts.API.Request.CreateLogAnomalyDetector.EvaluationFrequency?
        @Named("filterPattern")
        public var filterPattern: String?
        @Named("kmsKeyId")
        public var kmsKeyId: String?
        @Named("anomalyVisibilityTime")
        public var anomalyVisibilityTime: Int64?
        public var tags: [String: String]?

        public init(
            logGroupArnList: [String],
            detectorName: String? = nil,
            evaluationFrequency: AmazonCloudWatchLogsContracts.API.Request.CreateLogAnomalyDetector.EvaluationFrequency? = nil,
            filterPattern: String? = nil,
            kmsKeyId: String? = nil,
            anomalyVisibilityTime: Int64? = nil,
            tags: [String: String]? = nil
        ) {
            self.logGroupArnList = logGroupArnList
            self.detectorName = detectorName
            self.evaluationFrequency = evaluationFrequency
            self.filterPattern = filterPattern
            self.kmsKeyId = kmsKeyId
            self.anomalyVisibilityTime = anomalyVisibilityTime
            self.tags = tags
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateLogGroup: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String
        @Named("kmsKeyId")
        public var kmsKeyId: String?
        public var tags: [String: String]?
        @Named("logGroupClass")
        public var logGroupClass: AmazonCloudWatchLogsContracts.API.Request.CreateLogGroup.LogGroupClass?
        @Named("deletionProtectionEnabled")
        public var deletionProtectionEnabled: Bool?

        public init(
            logGroupName: String,
            kmsKeyId: String? = nil,
            tags: [String: String]? = nil,
            logGroupClass: AmazonCloudWatchLogsContracts.API.Request.CreateLogGroup.LogGroupClass? = nil,
            deletionProtectionEnabled: Bool? = nil
        ) {
            self.logGroupName = logGroupName
            self.kmsKeyId = kmsKeyId
            self.tags = tags
            self.logGroupClass = logGroupClass
            self.deletionProtectionEnabled = deletionProtectionEnabled
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateLogStream: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String
        @Named("logStreamName")
        public var logStreamName: String

        public init(logGroupName: String, logStreamName: String) {
            self.logGroupName = logGroupName
            self.logStreamName = logStreamName
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateLookupTable: Hashable, Sendable, JSON.Coded {
        @Named("lookupTableName")
        public var lookupTableName: String
        public var description: String?
        @Named("tableBody")
        public var tableBody: String?
        @Named("queryId")
        public var queryId: String?
        @Named("kmsKeyId")
        public var kmsKeyId: String?
        public var tags: [String: String]?

        public init(lookupTableName: String, description: String? = nil, tableBody: String? = nil, queryId: String? = nil, kmsKeyId: String? = nil, tags: [String: String]? = nil) {
            self.lookupTableName = lookupTableName
            self.description = description
            self.tableBody = tableBody
            self.queryId = queryId
            self.kmsKeyId = kmsKeyId
            self.tags = tags
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateScheduledQuery: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("queryLanguage")
        public var queryLanguage: AmazonCloudWatchLogsContracts.API.Request.CreateScheduledQuery.QueryLanguage
        @Named("queryString")
        public var queryString: String
        @Named("scheduleExpression")
        public var scheduleExpression: String
        @Named("executionRoleArn")
        public var executionRoleArn: String
        public var description: String?
        @Named("logGroupIdentifiers")
        public var logGroupIdentifiers: [String]?
        public var timezone: String?
        @Named("startTimeOffset")
        public var startTimeOffset: Int64?
        @Named("endTimeOffset")
        public var endTimeOffset: Int64?
        @Named("destinationConfiguration")
        public var destinationConfiguration: Amazon.CloudWatchLogs.DestinationConfiguration?
        @Named("scheduleStartTime")
        public var scheduleStartTime: Int64?
        @Named("scheduleEndTime")
        public var scheduleEndTime: Int64?
        public var state: AmazonCloudWatchLogsContracts.API.Request.CreateScheduledQuery.State?
        public var tags: [String: String]?

        public init(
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
        ) {
            self.name = name
            self.queryLanguage = queryLanguage
            self.queryString = queryString
            self.scheduleExpression = scheduleExpression
            self.executionRoleArn = executionRoleArn
            self.description = description
            self.logGroupIdentifiers = logGroupIdentifiers
            self.timezone = timezone
            self.startTimeOffset = startTimeOffset
            self.endTimeOffset = endTimeOffset
            self.destinationConfiguration = destinationConfiguration
            self.scheduleStartTime = scheduleStartTime
            self.scheduleEndTime = scheduleEndTime
            self.state = state
            self.tags = tags
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccountPolicy: Hashable, Sendable, JSON.Coded {
        @Named("policyName")
        public var policyName: String
        @Named("policyType")
        public var policyType: AmazonCloudWatchLogsContracts.API.Request.DeleteAccountPolicy.PolicyType
        @Named("dryRun")
        public var dryRun: Bool?

        public init(policyName: String, policyType: AmazonCloudWatchLogsContracts.API.Request.DeleteAccountPolicy.PolicyType, dryRun: Bool? = nil) {
            self.policyName = policyName
            self.policyType = policyType
            self.dryRun = dryRun
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteDataProtectionPolicy: Hashable, Sendable, JSON.Coded {
        @Named("logGroupIdentifier")
        public var logGroupIdentifier: String

        public init(logGroupIdentifier: String) {
            self.logGroupIdentifier = logGroupIdentifier
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteDelivery: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteDeliveryDestination: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteDeliveryDestinationPolicy: Hashable, Sendable, JSON.Coded {
        @Named("deliveryDestinationName")
        public var deliveryDestinationName: String

        public init(deliveryDestinationName: String) {
            self.deliveryDestinationName = deliveryDestinationName
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteDeliverySource: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteDestination: Hashable, Sendable, JSON.Coded {
        @Named("destinationName")
        public var destinationName: String

        public init(destinationName: String) {
            self.destinationName = destinationName
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteIndexPolicy: Hashable, Sendable, JSON.Coded {
        @Named("logGroupIdentifier")
        public var logGroupIdentifier: String

        public init(logGroupIdentifier: String) {
            self.logGroupIdentifier = logGroupIdentifier
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteIntegration: Hashable, Sendable, JSON.Coded {
        @Named("integrationName")
        public var integrationName: String
        public var force: Bool?

        public init(integrationName: String, force: Bool? = nil) {
            self.integrationName = integrationName
            self.force = force
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteLogAnomalyDetector: Hashable, Sendable, JSON.Coded {
        @Named("anomalyDetectorArn")
        public var anomalyDetectorArn: String

        public init(anomalyDetectorArn: String) {
            self.anomalyDetectorArn = anomalyDetectorArn
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteLogGroup: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String

        public init(logGroupName: String) {
            self.logGroupName = logGroupName
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteLogStream: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String
        @Named("logStreamName")
        public var logStreamName: String

        public init(logGroupName: String, logStreamName: String) {
            self.logGroupName = logGroupName
            self.logStreamName = logStreamName
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteLookupTable: Hashable, Sendable, JSON.Coded {
        @Named("lookupTableArn")
        public var lookupTableArn: String

        public init(lookupTableArn: String) {
            self.lookupTableArn = lookupTableArn
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteMetricFilter: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String
        @Named("filterName")
        public var filterName: String

        public init(logGroupName: String, filterName: String) {
            self.logGroupName = logGroupName
            self.filterName = filterName
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteQueryDefinition: Hashable, Sendable, JSON.Coded {
        @Named("queryDefinitionId")
        public var queryDefinitionId: String

        public init(queryDefinitionId: String) {
            self.queryDefinitionId = queryDefinitionId
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteResourcePolicy: Hashable, Sendable, JSON.Coded {
        @Named("policyName")
        public var policyName: String?
        @Named("resourceArn")
        public var resourceArn: String?
        @Named("expectedRevisionId")
        public var expectedRevisionId: String?

        public init(policyName: String? = nil, resourceArn: String? = nil, expectedRevisionId: String? = nil) {
            self.policyName = policyName
            self.resourceArn = resourceArn
            self.expectedRevisionId = expectedRevisionId
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteRetentionPolicy: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String

        public init(logGroupName: String) {
            self.logGroupName = logGroupName
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteScheduledQuery: Hashable, Sendable, JSON.Coded {
        public var identifier: String

        public init(identifier: String) {
            self.identifier = identifier
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteSubscriptionFilter: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String
        @Named("filterName")
        public var filterName: String

        public init(logGroupName: String, filterName: String) {
            self.logGroupName = logGroupName
            self.filterName = filterName
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteSyslogConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("logGroupIdentifier")
        public var logGroupIdentifier: String
        @Named("vpcEndpointId")
        public var vpcEndpointId: String?

        public init(logGroupIdentifier: String, vpcEndpointId: String? = nil) {
            self.logGroupIdentifier = logGroupIdentifier
            self.vpcEndpointId = vpcEndpointId
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteTransformer: Hashable, Sendable, JSON.Coded {
        @Named("logGroupIdentifier")
        public var logGroupIdentifier: String

        public init(logGroupIdentifier: String) {
            self.logGroupIdentifier = logGroupIdentifier
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeAccountPolicies: Hashable, Sendable, JSON.Coded {
        @Named("policyType")
        public var policyType: AmazonCloudWatchLogsContracts.API.Request.DescribeAccountPolicies.PolicyType
        @Named("policyName")
        public var policyName: String?
        @Named("accountIdentifiers")
        public var accountIdentifiers: [String]?
        @Named("nextToken")
        public var nextToken: String?

        public init(
            policyType: AmazonCloudWatchLogsContracts.API.Request.DescribeAccountPolicies.PolicyType,
            policyName: String? = nil,
            accountIdentifiers: [String]? = nil,
            nextToken: String? = nil
        ) {
            self.policyType = policyType
            self.policyName = policyName
            self.accountIdentifiers = accountIdentifiers
            self.nextToken = nextToken
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeConfigurationTemplates: Hashable, Sendable, JSON.Coded {
        public var service: String?
        @Named("logTypes")
        public var logTypes: [String]?
        @Named("resourceTypes")
        public var resourceTypes: [String]?
        @Named("deliveryDestinationTypes")
        public var deliveryDestinationTypes: [AmazonCloudWatchLogsContracts.API.Request.DescribeConfigurationTemplates.DeliveryDestinationTypes]?
        @Named("nextToken")
        public var nextToken: String?
        public var limit: Int32?

        public init(
            service: String? = nil,
            logTypes: [String]? = nil,
            resourceTypes: [String]? = nil,
            deliveryDestinationTypes: [AmazonCloudWatchLogsContracts.API.Request.DescribeConfigurationTemplates.DeliveryDestinationTypes]? = nil,
            nextToken: String? = nil,
            limit: Int32? = nil
        ) {
            self.service = service
            self.logTypes = logTypes
            self.resourceTypes = resourceTypes
            self.deliveryDestinationTypes = deliveryDestinationTypes
            self.nextToken = nextToken
            self.limit = limit
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeDeliveries: Hashable, Sendable, JSON.Coded {
        @Named("nextToken")
        public var nextToken: String?
        public var limit: Int32?
        @Named("deliverySourceNames")
        public var deliverySourceNames: [String]?

        public init(nextToken: String? = nil, limit: Int32? = nil, deliverySourceNames: [String]? = nil) {
            self.nextToken = nextToken
            self.limit = limit
            self.deliverySourceNames = deliverySourceNames
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeDeliveryDestinations: Hashable, Sendable, JSON.Coded {
        @Named("nextToken")
        public var nextToken: String?
        public var limit: Int32?
        public var names: [String]?

        public init(nextToken: String? = nil, limit: Int32? = nil, names: [String]? = nil) {
            self.nextToken = nextToken
            self.limit = limit
            self.names = names
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeDeliverySources: Hashable, Sendable, JSON.Coded {
        @Named("nextToken")
        public var nextToken: String?
        public var limit: Int32?
        @Named("resourceArns")
        public var resourceArns: [String]?

        public init(nextToken: String? = nil, limit: Int32? = nil, resourceArns: [String]? = nil) {
            self.nextToken = nextToken
            self.limit = limit
            self.resourceArns = resourceArns
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeDestinations: Hashable, Sendable, JSON.Coded {
        @Named("DestinationNamePrefix")
        public var destinationNamePrefix: String?
        @Named("nextToken")
        public var nextToken: String?
        public var limit: Int32?

        public init(destinationNamePrefix: String? = nil, nextToken: String? = nil, limit: Int32? = nil) {
            self.destinationNamePrefix = destinationNamePrefix
            self.nextToken = nextToken
            self.limit = limit
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeExportTasks: Hashable, Sendable, JSON.Coded {
        @Named("taskId")
        public var taskId: String?
        @Named("statusCode")
        public var statusCode: AmazonCloudWatchLogsContracts.API.Request.DescribeExportTasks.StatusCode?
        @Named("nextToken")
        public var nextToken: String?
        public var limit: Int32?

        public init(taskId: String? = nil, statusCode: AmazonCloudWatchLogsContracts.API.Request.DescribeExportTasks.StatusCode? = nil, nextToken: String? = nil, limit: Int32? = nil) {
            self.taskId = taskId
            self.statusCode = statusCode
            self.nextToken = nextToken
            self.limit = limit
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeFieldIndexes: Hashable, Sendable, JSON.Coded {
        @Named("logGroupIdentifiers")
        public var logGroupIdentifiers: [String]
        @Named("indexCategories")
        public var indexCategories: [AmazonCloudWatchLogsContracts.API.Request.DescribeFieldIndexes.IndexCategories]?
        @Named("nextToken")
        public var nextToken: String?

        public init(logGroupIdentifiers: [String], indexCategories: [AmazonCloudWatchLogsContracts.API.Request.DescribeFieldIndexes.IndexCategories]? = nil, nextToken: String? = nil) {
            self.logGroupIdentifiers = logGroupIdentifiers
            self.indexCategories = indexCategories
            self.nextToken = nextToken
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeImportTaskBatches: Hashable, Sendable, JSON.Coded {
        @Named("importId")
        public var importId: String
        @Named("batchImportStatus")
        public var batchImportStatus: [AmazonCloudWatchLogsContracts.API.Request.DescribeImportTaskBatches.BatchImportStatus]?
        public var limit: Int32?
        @Named("nextToken")
        public var nextToken: String?

        public init(
            importId: String,
            batchImportStatus: [AmazonCloudWatchLogsContracts.API.Request.DescribeImportTaskBatches.BatchImportStatus]? = nil,
            limit: Int32? = nil,
            nextToken: String? = nil
        ) {
            self.importId = importId
            self.batchImportStatus = batchImportStatus
            self.limit = limit
            self.nextToken = nextToken
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeImportTasks: Hashable, Sendable, JSON.Coded {
        @Named("importId")
        public var importId: String?
        @Named("importStatus")
        public var importStatus: AmazonCloudWatchLogsContracts.API.Request.DescribeImportTasks.ImportStatus?
        @Named("importSourceArn")
        public var importSourceArn: String?
        public var limit: Int32?
        @Named("nextToken")
        public var nextToken: String?

        public init(
            importId: String? = nil,
            importStatus: AmazonCloudWatchLogsContracts.API.Request.DescribeImportTasks.ImportStatus? = nil,
            importSourceArn: String? = nil,
            limit: Int32? = nil,
            nextToken: String? = nil
        ) {
            self.importId = importId
            self.importStatus = importStatus
            self.importSourceArn = importSourceArn
            self.limit = limit
            self.nextToken = nextToken
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeIndexPolicies: Hashable, Sendable, JSON.Coded {
        @Named("logGroupIdentifiers")
        public var logGroupIdentifiers: [String]
        @Named("nextToken")
        public var nextToken: String?

        public init(logGroupIdentifiers: [String], nextToken: String? = nil) {
            self.logGroupIdentifiers = logGroupIdentifiers
            self.nextToken = nextToken
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeLogGroups: Hashable, Sendable, JSON.Coded {
        @Named("accountIdentifiers")
        public var accountIdentifiers: [String]?
        @Named("logGroupNamePrefix")
        public var logGroupNamePrefix: String?
        @Named("logGroupNamePattern")
        public var logGroupNamePattern: String?
        @Named("nextToken")
        public var nextToken: String?
        public var limit: Int32?
        @Named("includeLinkedAccounts")
        public var includeLinkedAccounts: Bool?
        @Named("logGroupClass")
        public var logGroupClass: AmazonCloudWatchLogsContracts.API.Request.DescribeLogGroups.LogGroupClass?
        @Named("logGroupIdentifiers")
        public var logGroupIdentifiers: [String]?

        public init(
            accountIdentifiers: [String]? = nil,
            logGroupNamePrefix: String? = nil,
            logGroupNamePattern: String? = nil,
            nextToken: String? = nil,
            limit: Int32? = nil,
            includeLinkedAccounts: Bool? = nil,
            logGroupClass: AmazonCloudWatchLogsContracts.API.Request.DescribeLogGroups.LogGroupClass? = nil,
            logGroupIdentifiers: [String]? = nil
        ) {
            self.accountIdentifiers = accountIdentifiers
            self.logGroupNamePrefix = logGroupNamePrefix
            self.logGroupNamePattern = logGroupNamePattern
            self.nextToken = nextToken
            self.limit = limit
            self.includeLinkedAccounts = includeLinkedAccounts
            self.logGroupClass = logGroupClass
            self.logGroupIdentifiers = logGroupIdentifiers
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeLogStreams: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String?
        @Named("logGroupIdentifier")
        public var logGroupIdentifier: String?
        @Named("logStreamNamePrefix")
        public var logStreamNamePrefix: String?
        @Named("orderBy")
        public var orderBy: AmazonCloudWatchLogsContracts.API.Request.DescribeLogStreams.OrderBy?
        public var descending: Bool?
        @Named("nextToken")
        public var nextToken: String?
        public var limit: Int32?

        public init(
            logGroupName: String? = nil,
            logGroupIdentifier: String? = nil,
            logStreamNamePrefix: String? = nil,
            orderBy: AmazonCloudWatchLogsContracts.API.Request.DescribeLogStreams.OrderBy? = nil,
            descending: Bool? = nil,
            nextToken: String? = nil,
            limit: Int32? = nil
        ) {
            self.logGroupName = logGroupName
            self.logGroupIdentifier = logGroupIdentifier
            self.logStreamNamePrefix = logStreamNamePrefix
            self.orderBy = orderBy
            self.descending = descending
            self.nextToken = nextToken
            self.limit = limit
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeLookupTables: Hashable, Sendable, JSON.Coded {
        @Named("lookupTableNamePrefix")
        public var lookupTableNamePrefix: String?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?

        public init(lookupTableNamePrefix: String? = nil, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.lookupTableNamePrefix = lookupTableNamePrefix
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeMetricFilters: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String?
        @Named("filterNamePrefix")
        public var filterNamePrefix: String?
        @Named("nextToken")
        public var nextToken: String?
        public var limit: Int32?
        @Named("metricName")
        public var metricName: String?
        @Named("metricNamespace")
        public var metricNamespace: String?

        public init(logGroupName: String? = nil, filterNamePrefix: String? = nil, nextToken: String? = nil, limit: Int32? = nil, metricName: String? = nil, metricNamespace: String? = nil) {
            self.logGroupName = logGroupName
            self.filterNamePrefix = filterNamePrefix
            self.nextToken = nextToken
            self.limit = limit
            self.metricName = metricName
            self.metricNamespace = metricNamespace
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeQueries: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String?
        public var status: AmazonCloudWatchLogsContracts.API.Request.DescribeQueries.Status?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?
        @Named("queryLanguage")
        public var queryLanguage: AmazonCloudWatchLogsContracts.API.Request.DescribeQueries.QueryLanguage?

        public init(
            logGroupName: String? = nil,
            status: AmazonCloudWatchLogsContracts.API.Request.DescribeQueries.Status? = nil,
            maxResults: Int32? = nil,
            nextToken: String? = nil,
            queryLanguage: AmazonCloudWatchLogsContracts.API.Request.DescribeQueries.QueryLanguage? = nil
        ) {
            self.logGroupName = logGroupName
            self.status = status
            self.maxResults = maxResults
            self.nextToken = nextToken
            self.queryLanguage = queryLanguage
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeQueryDefinitions: Hashable, Sendable, JSON.Coded {
        @Named("queryLanguage")
        public var queryLanguage: AmazonCloudWatchLogsContracts.API.Request.DescribeQueryDefinitions.QueryLanguage?
        @Named("queryDefinitionNamePrefix")
        public var queryDefinitionNamePrefix: String?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?

        public init(
            queryLanguage: AmazonCloudWatchLogsContracts.API.Request.DescribeQueryDefinitions.QueryLanguage? = nil,
            queryDefinitionNamePrefix: String? = nil,
            maxResults: Int32? = nil,
            nextToken: String? = nil
        ) {
            self.queryLanguage = queryLanguage
            self.queryDefinitionNamePrefix = queryDefinitionNamePrefix
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeResourcePolicies: Hashable, Sendable, JSON.Coded {
        @Named("nextToken")
        public var nextToken: String?
        public var limit: Int32?
        @Named("resourceArn")
        public var resourceArn: String?
        @Named("policyScope")
        public var policyScope: AmazonCloudWatchLogsContracts.API.Request.DescribeResourcePolicies.PolicyScope?

        public init(nextToken: String? = nil, limit: Int32? = nil, resourceArn: String? = nil, policyScope: AmazonCloudWatchLogsContracts.API.Request.DescribeResourcePolicies.PolicyScope? = nil) {
            self.nextToken = nextToken
            self.limit = limit
            self.resourceArn = resourceArn
            self.policyScope = policyScope
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DescribeSubscriptionFilters: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String
        @Named("filterNamePrefix")
        public var filterNamePrefix: String?
        @Named("nextToken")
        public var nextToken: String?
        public var limit: Int32?

        public init(logGroupName: String, filterNamePrefix: String? = nil, nextToken: String? = nil, limit: Int32? = nil) {
            self.logGroupName = logGroupName
            self.filterNamePrefix = filterNamePrefix
            self.nextToken = nextToken
            self.limit = limit
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisassociateKmsKey: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String?
        @Named("resourceIdentifier")
        public var resourceIdentifier: String?

        public init(logGroupName: String? = nil, resourceIdentifier: String? = nil) {
            self.logGroupName = logGroupName
            self.resourceIdentifier = resourceIdentifier
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisassociateSourceFromS3TableIntegration: Hashable, Sendable, JSON.Coded {
        public var identifier: String

        public init(identifier: String) {
            self.identifier = identifier
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterLogEvents: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String?
        @Named("logGroupIdentifier")
        public var logGroupIdentifier: String?
        @Named("logStreamNames")
        public var logStreamNames: [String]?
        @Named("logStreamNamePrefix")
        public var logStreamNamePrefix: String?
        @Named("startTime")
        public var startTime: Int64?
        @Named("endTime")
        public var endTime: Int64?
        @Named("filterPattern")
        public var filterPattern: String?
        @Named("nextToken")
        public var nextToken: String?
        public var limit: Int32?
        @Named("startFromHead")
        public var startFromHead: Bool?
        public var interleaved: Bool?
        public var unmask: Bool?

        public init(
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
        ) {
            self.logGroupName = logGroupName
            self.logGroupIdentifier = logGroupIdentifier
            self.logStreamNames = logStreamNames
            self.logStreamNamePrefix = logStreamNamePrefix
            self.startTime = startTime
            self.endTime = endTime
            self.filterPattern = filterPattern
            self.nextToken = nextToken
            self.limit = limit
            self.startFromHead = startFromHead
            self.interleaved = interleaved
            self.unmask = unmask
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDataProtectionPolicy: Hashable, Sendable, JSON.Coded {
        @Named("logGroupIdentifier")
        public var logGroupIdentifier: String

        public init(logGroupIdentifier: String) {
            self.logGroupIdentifier = logGroupIdentifier
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDelivery: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeliveryDestination: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeliveryDestinationPolicy: Hashable, Sendable, JSON.Coded {
        @Named("deliveryDestinationName")
        public var deliveryDestinationName: String

        public init(deliveryDestinationName: String) {
            self.deliveryDestinationName = deliveryDestinationName
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeliverySource: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIntegration: Hashable, Sendable, JSON.Coded {
        @Named("integrationName")
        public var integrationName: String

        public init(integrationName: String) {
            self.integrationName = integrationName
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLogAnomalyDetector: Hashable, Sendable, JSON.Coded {
        @Named("anomalyDetectorArn")
        public var anomalyDetectorArn: String

        public init(anomalyDetectorArn: String) {
            self.anomalyDetectorArn = anomalyDetectorArn
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLogEvents: Hashable, Sendable, JSON.Coded {
        @Named("logStreamName")
        public var logStreamName: String
        @Named("logGroupName")
        public var logGroupName: String?
        @Named("logGroupIdentifier")
        public var logGroupIdentifier: String?
        @Named("startTime")
        public var startTime: Int64?
        @Named("endTime")
        public var endTime: Int64?
        @Named("nextToken")
        public var nextToken: String?
        public var limit: Int32?
        @Named("startFromHead")
        public var startFromHead: Bool?
        public var unmask: Bool?

        public init(
            logStreamName: String,
            logGroupName: String? = nil,
            logGroupIdentifier: String? = nil,
            startTime: Int64? = nil,
            endTime: Int64? = nil,
            nextToken: String? = nil,
            limit: Int32? = nil,
            startFromHead: Bool? = nil,
            unmask: Bool? = nil
        ) {
            self.logStreamName = logStreamName
            self.logGroupName = logGroupName
            self.logGroupIdentifier = logGroupIdentifier
            self.startTime = startTime
            self.endTime = endTime
            self.nextToken = nextToken
            self.limit = limit
            self.startFromHead = startFromHead
            self.unmask = unmask
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLogFields: Hashable, Sendable, JSON.Coded {
        @Named("dataSourceName")
        public var dataSourceName: String
        @Named("dataSourceType")
        public var dataSourceType: String

        public init(dataSourceName: String, dataSourceType: String) {
            self.dataSourceName = dataSourceName
            self.dataSourceType = dataSourceType
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLogGroupFields: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String?
        public var time: Int64?
        @Named("logGroupIdentifier")
        public var logGroupIdentifier: String?

        public init(logGroupName: String? = nil, time: Int64? = nil, logGroupIdentifier: String? = nil) {
            self.logGroupName = logGroupName
            self.time = time
            self.logGroupIdentifier = logGroupIdentifier
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLogObject: Hashable, Sendable, JSON.Coded {
        @Named("logObjectPointer")
        public var logObjectPointer: String
        public var unmask: Bool?

        public init(logObjectPointer: String, unmask: Bool? = nil) {
            self.logObjectPointer = logObjectPointer
            self.unmask = unmask
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLogRecord: Hashable, Sendable, JSON.Coded {
        @Named("logRecordPointer")
        public var logRecordPointer: String
        public var unmask: Bool?

        public init(logRecordPointer: String, unmask: Bool? = nil) {
            self.logRecordPointer = logRecordPointer
            self.unmask = unmask
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetLookupTable: Hashable, Sendable, JSON.Coded {
        @Named("lookupTableArn")
        public var lookupTableArn: String

        public init(lookupTableArn: String) {
            self.lookupTableArn = lookupTableArn
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetQueryResults: Hashable, Sendable, JSON.Coded {
        @Named("queryId")
        public var queryId: String
        @Named("nextToken")
        public var nextToken: String?
        @Named("maxItems")
        public var maxItems: Int32?

        public init(queryId: String, nextToken: String? = nil, maxItems: Int32? = nil) {
            self.queryId = queryId
            self.nextToken = nextToken
            self.maxItems = maxItems
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetScheduledQuery: Hashable, Sendable, JSON.Coded {
        public var identifier: String

        public init(identifier: String) {
            self.identifier = identifier
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetScheduledQueryHistory: Hashable, Sendable, JSON.Coded {
        public var identifier: String
        @Named("startTime")
        public var startTime: Int64
        @Named("endTime")
        public var endTime: Int64
        @Named("executionStatuses")
        public var executionStatuses: [AmazonCloudWatchLogsContracts.API.Request.GetScheduledQueryHistory.ExecutionStatuses]?
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?

        public init(
            identifier: String,
            startTime: Int64,
            endTime: Int64,
            executionStatuses: [AmazonCloudWatchLogsContracts.API.Request.GetScheduledQueryHistory.ExecutionStatuses]? = nil,
            maxResults: Int32? = nil,
            nextToken: String? = nil
        ) {
            self.identifier = identifier
            self.startTime = startTime
            self.endTime = endTime
            self.executionStatuses = executionStatuses
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetStorageTierPolicy: Hashable, Sendable, JSON.Coded {

        public init() {
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTransformer: Hashable, Sendable, JSON.Coded {
        @Named("logGroupIdentifier")
        public var logGroupIdentifier: String

        public init(logGroupIdentifier: String) {
            self.logGroupIdentifier = logGroupIdentifier
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAggregateLogGroupSummaries: Hashable, Sendable, JSON.Coded {
        @Named("groupBy")
        public var groupBy: AmazonCloudWatchLogsContracts.API.Request.ListAggregateLogGroupSummaries.GroupBy
        @Named("accountIdentifiers")
        public var accountIdentifiers: [String]?
        @Named("includeLinkedAccounts")
        public var includeLinkedAccounts: Bool?
        @Named("logGroupClass")
        public var logGroupClass: AmazonCloudWatchLogsContracts.API.Request.ListAggregateLogGroupSummaries.LogGroupClass?
        @Named("logGroupNamePattern")
        public var logGroupNamePattern: String?
        @Named("dataSources")
        public var dataSources: [Amazon.CloudWatchLogs.DataSourceFilter]?
        @Named("nextToken")
        public var nextToken: String?
        public var limit: Int32?

        public init(
            groupBy: AmazonCloudWatchLogsContracts.API.Request.ListAggregateLogGroupSummaries.GroupBy,
            accountIdentifiers: [String]? = nil,
            includeLinkedAccounts: Bool? = nil,
            logGroupClass: AmazonCloudWatchLogsContracts.API.Request.ListAggregateLogGroupSummaries.LogGroupClass? = nil,
            logGroupNamePattern: String? = nil,
            dataSources: [Amazon.CloudWatchLogs.DataSourceFilter]? = nil,
            nextToken: String? = nil,
            limit: Int32? = nil
        ) {
            self.groupBy = groupBy
            self.accountIdentifiers = accountIdentifiers
            self.includeLinkedAccounts = includeLinkedAccounts
            self.logGroupClass = logGroupClass
            self.logGroupNamePattern = logGroupNamePattern
            self.dataSources = dataSources
            self.nextToken = nextToken
            self.limit = limit
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAnomalies: Hashable, Sendable, JSON.Coded {
        @Named("anomalyDetectorArn")
        public var anomalyDetectorArn: String?
        @Named("suppressionState")
        public var suppressionState: AmazonCloudWatchLogsContracts.API.Request.ListAnomalies.SuppressionState?
        public var limit: Int32?
        @Named("nextToken")
        public var nextToken: String?

        public init(
            anomalyDetectorArn: String? = nil,
            suppressionState: AmazonCloudWatchLogsContracts.API.Request.ListAnomalies.SuppressionState? = nil,
            limit: Int32? = nil,
            nextToken: String? = nil
        ) {
            self.anomalyDetectorArn = anomalyDetectorArn
            self.suppressionState = suppressionState
            self.limit = limit
            self.nextToken = nextToken
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListIntegrations: Hashable, Sendable, JSON.Coded {
        @Named("integrationNamePrefix")
        public var integrationNamePrefix: String?
        @Named("integrationType")
        public var integrationType: String?
        @Named("integrationStatus")
        public var integrationStatus: AmazonCloudWatchLogsContracts.API.Request.ListIntegrations.IntegrationStatus?

        public init(integrationNamePrefix: String? = nil, integrationType: String? = nil, integrationStatus: AmazonCloudWatchLogsContracts.API.Request.ListIntegrations.IntegrationStatus? = nil) {
            self.integrationNamePrefix = integrationNamePrefix
            self.integrationType = integrationType
            self.integrationStatus = integrationStatus
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListLogAnomalyDetectors: Hashable, Sendable, JSON.Coded {
        @Named("filterLogGroupArn")
        public var filterLogGroupArn: String?
        public var limit: Int32?
        @Named("nextToken")
        public var nextToken: String?

        public init(filterLogGroupArn: String? = nil, limit: Int32? = nil, nextToken: String? = nil) {
            self.filterLogGroupArn = filterLogGroupArn
            self.limit = limit
            self.nextToken = nextToken
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListLogGroups: Hashable, Sendable, JSON.Coded {
        @Named("logGroupNamePattern")
        public var logGroupNamePattern: String?
        @Named("logGroupClass")
        public var logGroupClass: AmazonCloudWatchLogsContracts.API.Request.ListLogGroups.LogGroupClass?
        @Named("includeLinkedAccounts")
        public var includeLinkedAccounts: Bool?
        @Named("accountIdentifiers")
        public var accountIdentifiers: [String]?
        @Named("nextToken")
        public var nextToken: String?
        public var limit: Int32?
        @Named("dataSources")
        public var dataSources: [Amazon.CloudWatchLogs.DataSourceFilter]?
        @Named("fieldIndexNames")
        public var fieldIndexNames: [String]?
        @Named("logGroupTags")
        public var logGroupTags: [Amazon.CloudWatchLogs.TagFilter]?

        public init(
            logGroupNamePattern: String? = nil,
            logGroupClass: AmazonCloudWatchLogsContracts.API.Request.ListLogGroups.LogGroupClass? = nil,
            includeLinkedAccounts: Bool? = nil,
            accountIdentifiers: [String]? = nil,
            nextToken: String? = nil,
            limit: Int32? = nil,
            dataSources: [Amazon.CloudWatchLogs.DataSourceFilter]? = nil,
            fieldIndexNames: [String]? = nil,
            logGroupTags: [Amazon.CloudWatchLogs.TagFilter]? = nil
        ) {
            self.logGroupNamePattern = logGroupNamePattern
            self.logGroupClass = logGroupClass
            self.includeLinkedAccounts = includeLinkedAccounts
            self.accountIdentifiers = accountIdentifiers
            self.nextToken = nextToken
            self.limit = limit
            self.dataSources = dataSources
            self.fieldIndexNames = fieldIndexNames
            self.logGroupTags = logGroupTags
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListLogGroupsForQuery: Hashable, Sendable, JSON.Coded {
        @Named("queryId")
        public var queryId: String
        @Named("nextToken")
        public var nextToken: String?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(queryId: String, nextToken: String? = nil, maxResults: Int32? = nil) {
            self.queryId = queryId
            self.nextToken = nextToken
            self.maxResults = maxResults
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListScheduledQueries: Hashable, Sendable, JSON.Coded {
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?
        public var state: AmazonCloudWatchLogsContracts.API.Request.ListScheduledQueries.State?
        @Named("scheduleType")
        public var scheduleType: AmazonCloudWatchLogsContracts.API.Request.ListScheduledQueries.ScheduleType?

        public init(
            maxResults: Int32? = nil,
            nextToken: String? = nil,
            state: AmazonCloudWatchLogsContracts.API.Request.ListScheduledQueries.State? = nil,
            scheduleType: AmazonCloudWatchLogsContracts.API.Request.ListScheduledQueries.ScheduleType? = nil
        ) {
            self.maxResults = maxResults
            self.nextToken = nextToken
            self.state = state
            self.scheduleType = scheduleType
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSourcesForS3TableIntegration: Hashable, Sendable, JSON.Coded {
        @Named("integrationArn")
        public var integrationArn: String
        @Named("maxResults")
        public var maxResults: Int32?
        @Named("nextToken")
        public var nextToken: String?

        public init(integrationArn: String, maxResults: Int32? = nil, nextToken: String? = nil) {
            self.integrationArn = integrationArn
            self.maxResults = maxResults
            self.nextToken = nextToken
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSyslogConfigurations: Hashable, Sendable, JSON.Coded {
        @Named("logGroupIdentifier")
        public var logGroupIdentifier: String?
        @Named("vpcEndpointId")
        public var vpcEndpointId: String?
        @Named("nextToken")
        public var nextToken: String?
        @Named("maxResults")
        public var maxResults: Int32?

        public init(logGroupIdentifier: String? = nil, vpcEndpointId: String? = nil, nextToken: String? = nil, maxResults: Int32? = nil) {
            self.logGroupIdentifier = logGroupIdentifier
            self.vpcEndpointId = vpcEndpointId
            self.nextToken = nextToken
            self.maxResults = maxResults
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTagsForResource: Hashable, Sendable, JSON.Coded {
        @Named("resourceArn")
        public var resourceArn: String

        public init(resourceArn: String) {
            self.resourceArn = resourceArn
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTagsLogGroup: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String

        public init(logGroupName: String) {
            self.logGroupName = logGroupName
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutAccountPolicy: Hashable, Sendable, JSON.Coded {
        @Named("policyName")
        public var policyName: String
        @Named("policyDocument")
        public var policyDocument: String
        @Named("policyType")
        public var policyType: AmazonCloudWatchLogsContracts.API.Request.PutAccountPolicy.PolicyType
        public var scope: String?
        @Named("selectionCriteria")
        public var selectionCriteria: String?
        @Named("dryRun")
        public var dryRun: Bool?

        public init(
            policyName: String,
            policyDocument: String,
            policyType: AmazonCloudWatchLogsContracts.API.Request.PutAccountPolicy.PolicyType,
            scope: String? = nil,
            selectionCriteria: String? = nil,
            dryRun: Bool? = nil
        ) {
            self.policyName = policyName
            self.policyDocument = policyDocument
            self.policyType = policyType
            self.scope = scope
            self.selectionCriteria = selectionCriteria
            self.dryRun = dryRun
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutBearerTokenAuthentication: Hashable, Sendable, JSON.Coded {
        @Named("logGroupIdentifier")
        public var logGroupIdentifier: String
        @Named("bearerTokenAuthenticationEnabled")
        public var bearerTokenAuthenticationEnabled: Bool

        public init(logGroupIdentifier: String, bearerTokenAuthenticationEnabled: Bool) {
            self.logGroupIdentifier = logGroupIdentifier
            self.bearerTokenAuthenticationEnabled = bearerTokenAuthenticationEnabled
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutDataProtectionPolicy: Hashable, Sendable, JSON.Coded {
        @Named("logGroupIdentifier")
        public var logGroupIdentifier: String
        @Named("policyDocument")
        public var policyDocument: String

        public init(logGroupIdentifier: String, policyDocument: String) {
            self.logGroupIdentifier = logGroupIdentifier
            self.policyDocument = policyDocument
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutDeliveryDestination: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("outputFormat")
        public var outputFormat: AmazonCloudWatchLogsContracts.API.Request.PutDeliveryDestination.OutputFormat?
        @Named("deliveryDestinationConfiguration")
        public var deliveryDestinationConfiguration: Amazon.CloudWatchLogs.DeliveryDestinationConfiguration?
        @Named("deliveryDestinationType")
        public var deliveryDestinationType: AmazonCloudWatchLogsContracts.API.Request.PutDeliveryDestination.DeliveryDestinationType?
        @Named("roleArn")
        public var roleArn: String?
        public var tags: [String: String]?

        public init(
            name: String,
            outputFormat: AmazonCloudWatchLogsContracts.API.Request.PutDeliveryDestination.OutputFormat? = nil,
            deliveryDestinationConfiguration: Amazon.CloudWatchLogs.DeliveryDestinationConfiguration? = nil,
            deliveryDestinationType: AmazonCloudWatchLogsContracts.API.Request.PutDeliveryDestination.DeliveryDestinationType? = nil,
            roleArn: String? = nil,
            tags: [String: String]? = nil
        ) {
            self.name = name
            self.outputFormat = outputFormat
            self.deliveryDestinationConfiguration = deliveryDestinationConfiguration
            self.deliveryDestinationType = deliveryDestinationType
            self.roleArn = roleArn
            self.tags = tags
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutDeliveryDestinationPolicy: Hashable, Sendable, JSON.Coded {
        @Named("deliveryDestinationName")
        public var deliveryDestinationName: String
        @Named("deliveryDestinationPolicy")
        public var deliveryDestinationPolicy: String

        public init(deliveryDestinationName: String, deliveryDestinationPolicy: String) {
            self.deliveryDestinationName = deliveryDestinationName
            self.deliveryDestinationPolicy = deliveryDestinationPolicy
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutDeliverySource: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("resourceArn")
        public var resourceArn: String
        @Named("logType")
        public var logType: String
        public var tags: [String: String]?
        @Named("deliverySourceConfiguration")
        public var deliverySourceConfiguration: [String: String]?

        public init(name: String, resourceArn: String, logType: String, tags: [String: String]? = nil, deliverySourceConfiguration: [String: String]? = nil) {
            self.name = name
            self.resourceArn = resourceArn
            self.logType = logType
            self.tags = tags
            self.deliverySourceConfiguration = deliverySourceConfiguration
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutDestination: Hashable, Sendable, JSON.Coded {
        @Named("destinationName")
        public var destinationName: String
        @Named("targetArn")
        public var targetArn: String
        @Named("roleArn")
        public var roleArn: String
        public var tags: [String: String]?

        public init(destinationName: String, targetArn: String, roleArn: String, tags: [String: String]? = nil) {
            self.destinationName = destinationName
            self.targetArn = targetArn
            self.roleArn = roleArn
            self.tags = tags
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutDestinationPolicy: Hashable, Sendable, JSON.Coded {
        @Named("destinationName")
        public var destinationName: String
        @Named("accessPolicy")
        public var accessPolicy: String
        @Named("forceUpdate")
        public var forceUpdate: Bool?

        public init(destinationName: String, accessPolicy: String, forceUpdate: Bool? = nil) {
            self.destinationName = destinationName
            self.accessPolicy = accessPolicy
            self.forceUpdate = forceUpdate
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutIndexPolicy: Hashable, Sendable, JSON.Coded {
        @Named("logGroupIdentifier")
        public var logGroupIdentifier: String
        @Named("policyDocument")
        public var policyDocument: String

        public init(logGroupIdentifier: String, policyDocument: String) {
            self.logGroupIdentifier = logGroupIdentifier
            self.policyDocument = policyDocument
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutIntegration: Hashable, Sendable, JSON.Coded {
        @Named("integrationName")
        public var integrationName: String
        @Named("resourceConfig")
        public var resourceConfig: Amazon.CloudWatchLogs.ResourceConfig
        @Named("integrationType")
        public let integrationType: AmazonCloudWatchLogsContracts.API.Request.PutIntegration.IntegrationType

        public init(integrationName: String, resourceConfig: Amazon.CloudWatchLogs.ResourceConfig) {
            self.integrationName = integrationName
            self.resourceConfig = resourceConfig
            self.integrationType = .opensearch
        }

        private init(integrationName: String, resourceConfig: Amazon.CloudWatchLogs.ResourceConfig, integrationType: AmazonCloudWatchLogsContracts.API.Request.PutIntegration.IntegrationType) {
            self.integrationName = integrationName
            self.resourceConfig = resourceConfig
            self.integrationType = integrationType
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutLogEvents: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String
        @Named("logStreamName")
        public var logStreamName: String
        @Named("logEvents")
        public var logEvents: [Amazon.CloudWatchLogs.InputLogEvent]
        @Named("sequenceToken")
        public var sequenceToken: String?
        public var entity: Amazon.CloudWatchLogs.Entity?

        public init(logGroupName: String, logStreamName: String, logEvents: [Amazon.CloudWatchLogs.InputLogEvent], sequenceToken: String? = nil, entity: Amazon.CloudWatchLogs.Entity? = nil) {
            self.logGroupName = logGroupName
            self.logStreamName = logStreamName
            self.logEvents = logEvents
            self.sequenceToken = sequenceToken
            self.entity = entity
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutLogGroupDeletionProtection: Hashable, Sendable, JSON.Coded {
        @Named("logGroupIdentifier")
        public var logGroupIdentifier: String
        @Named("deletionProtectionEnabled")
        public var deletionProtectionEnabled: Bool

        public init(logGroupIdentifier: String, deletionProtectionEnabled: Bool) {
            self.logGroupIdentifier = logGroupIdentifier
            self.deletionProtectionEnabled = deletionProtectionEnabled
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutMetricFilter: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String
        @Named("filterName")
        public var filterName: String
        @Named("filterPattern")
        public var filterPattern: String
        @Named("metricTransformations")
        public var metricTransformations: [Amazon.CloudWatchLogs.MetricTransformation]
        @Named("applyOnTransformedLogs")
        public var applyOnTransformedLogs: Bool?
        @Named("fieldSelectionCriteria")
        public var fieldSelectionCriteria: String?
        @Named("emitSystemFieldDimensions")
        public var emitSystemFieldDimensions: [String]?

        public init(
            logGroupName: String,
            filterName: String,
            filterPattern: String,
            metricTransformations: [Amazon.CloudWatchLogs.MetricTransformation],
            applyOnTransformedLogs: Bool? = nil,
            fieldSelectionCriteria: String? = nil,
            emitSystemFieldDimensions: [String]? = nil
        ) {
            self.logGroupName = logGroupName
            self.filterName = filterName
            self.filterPattern = filterPattern
            self.metricTransformations = metricTransformations
            self.applyOnTransformedLogs = applyOnTransformedLogs
            self.fieldSelectionCriteria = fieldSelectionCriteria
            self.emitSystemFieldDimensions = emitSystemFieldDimensions
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutQueryDefinition: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("queryString")
        public var queryString: String
        @Named("queryLanguage")
        public var queryLanguage: AmazonCloudWatchLogsContracts.API.Request.PutQueryDefinition.QueryLanguage?
        @Named("queryDefinitionId")
        public var queryDefinitionId: String?
        @Named("logGroupNames")
        public var logGroupNames: [String]?
        @Named("clientToken")
        public var clientToken: String?
        public var parameters: [Amazon.CloudWatchLogs.QueryParameter]?

        public init(
            name: String,
            queryString: String,
            queryLanguage: AmazonCloudWatchLogsContracts.API.Request.PutQueryDefinition.QueryLanguage? = nil,
            queryDefinitionId: String? = nil,
            logGroupNames: [String]? = nil,
            clientToken: String? = nil,
            parameters: [Amazon.CloudWatchLogs.QueryParameter]? = nil
        ) {
            self.name = name
            self.queryString = queryString
            self.queryLanguage = queryLanguage
            self.queryDefinitionId = queryDefinitionId
            self.logGroupNames = logGroupNames
            self.clientToken = clientToken
            self.parameters = parameters
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutResourcePolicy: Hashable, Sendable, JSON.Coded {
        @Named("policyName")
        public var policyName: String?
        @Named("policyDocument")
        public var policyDocument: String?
        @Named("resourceArn")
        public var resourceArn: String?
        @Named("expectedRevisionId")
        public var expectedRevisionId: String?

        public init(policyName: String? = nil, policyDocument: String? = nil, resourceArn: String? = nil, expectedRevisionId: String? = nil) {
            self.policyName = policyName
            self.policyDocument = policyDocument
            self.resourceArn = resourceArn
            self.expectedRevisionId = expectedRevisionId
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutRetentionPolicy: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String
        @Named("retentionInDays")
        public var retentionInDays: Int32

        public init(logGroupName: String, retentionInDays: Int32) {
            self.logGroupName = logGroupName
            self.retentionInDays = retentionInDays
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutStorageTierPolicy: Hashable, Sendable, JSON.Coded {
        @Named("storageTier")
        public var storageTier: AmazonCloudWatchLogsContracts.API.Request.PutStorageTierPolicy.StorageTier

        public init(storageTier: AmazonCloudWatchLogsContracts.API.Request.PutStorageTierPolicy.StorageTier) {
            self.storageTier = storageTier
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutSubscriptionFilter: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String
        @Named("filterName")
        public var filterName: String
        @Named("filterPattern")
        public var filterPattern: String
        @Named("destinationArn")
        public var destinationArn: String?
        @Named("roleArn")
        public var roleArn: String?
        public var distribution: AmazonCloudWatchLogsContracts.API.Request.PutSubscriptionFilter.Distribution?
        @Named("applyOnTransformedLogs")
        public var applyOnTransformedLogs: Bool?
        @Named("fieldSelectionCriteria")
        public var fieldSelectionCriteria: String?
        @Named("emitSystemFields")
        public var emitSystemFields: [String]?
        @Named("otlpDestination")
        public var otlpDestination: Amazon.CloudWatchLogs.OtlpDestinationConfiguration?

        public init(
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
        ) {
            self.logGroupName = logGroupName
            self.filterName = filterName
            self.filterPattern = filterPattern
            self.destinationArn = destinationArn
            self.roleArn = roleArn
            self.distribution = distribution
            self.applyOnTransformedLogs = applyOnTransformedLogs
            self.fieldSelectionCriteria = fieldSelectionCriteria
            self.emitSystemFields = emitSystemFields
            self.otlpDestination = otlpDestination
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutSyslogConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("logGroupIdentifier")
        public var logGroupIdentifier: String
        @Named("vpcEndpointId")
        public var vpcEndpointId: String?

        public init(logGroupIdentifier: String, vpcEndpointId: String? = nil) {
            self.logGroupIdentifier = logGroupIdentifier
            self.vpcEndpointId = vpcEndpointId
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutTransformer: Hashable, Sendable, JSON.Coded {
        @Named("logGroupIdentifier")
        public var logGroupIdentifier: String
        @Named("transformerConfig")
        public var transformerConfig: [Amazon.CloudWatchLogs.Processor]

        public init(logGroupIdentifier: String, transformerConfig: [Amazon.CloudWatchLogs.Processor]) {
            self.logGroupIdentifier = logGroupIdentifier
            self.transformerConfig = transformerConfig
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartLiveTail: Hashable, Sendable, JSON.Coded {
        @Named("logGroupIdentifiers")
        public var logGroupIdentifiers: [String]
        @Named("logStreamNames")
        public var logStreamNames: [String]?
        @Named("logStreamNamePrefixes")
        public var logStreamNamePrefixes: [String]?
        @Named("logEventFilterPattern")
        public var logEventFilterPattern: String?

        public init(logGroupIdentifiers: [String], logStreamNames: [String]? = nil, logStreamNamePrefixes: [String]? = nil, logEventFilterPattern: String? = nil) {
            self.logGroupIdentifiers = logGroupIdentifiers
            self.logStreamNames = logStreamNames
            self.logStreamNamePrefixes = logStreamNamePrefixes
            self.logEventFilterPattern = logEventFilterPattern
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartQuery: Hashable, Sendable, JSON.Coded {
        @Named("startTime")
        public var startTime: Int64
        @Named("endTime")
        public var endTime: Int64
        @Named("queryString")
        public var queryString: String
        @Named("queryLanguage")
        public var queryLanguage: AmazonCloudWatchLogsContracts.API.Request.StartQuery.QueryLanguage?
        @Named("logGroupName")
        public var logGroupName: String?
        @Named("logGroupNames")
        public var logGroupNames: [String]?
        @Named("logGroupIdentifiers")
        public var logGroupIdentifiers: [String]?
        public var limit: Int32?

        public init(
            startTime: Int64,
            endTime: Int64,
            queryString: String,
            queryLanguage: AmazonCloudWatchLogsContracts.API.Request.StartQuery.QueryLanguage? = nil,
            logGroupName: String? = nil,
            logGroupNames: [String]? = nil,
            logGroupIdentifiers: [String]? = nil,
            limit: Int32? = nil
        ) {
            self.startTime = startTime
            self.endTime = endTime
            self.queryString = queryString
            self.queryLanguage = queryLanguage
            self.logGroupName = logGroupName
            self.logGroupNames = logGroupNames
            self.logGroupIdentifiers = logGroupIdentifiers
            self.limit = limit
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StopQuery: Hashable, Sendable, JSON.Coded {
        @Named("queryId")
        public var queryId: String

        public init(queryId: String) {
            self.queryId = queryId
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagLogGroup: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String
        public var tags: [String: String]

        public init(logGroupName: String, tags: [String: String]) {
            self.logGroupName = logGroupName
            self.tags = tags
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagResource: Hashable, Sendable, JSON.Coded {
        @Named("resourceArn")
        public var resourceArn: String
        public var tags: [String: String]

        public init(resourceArn: String, tags: [String: String]) {
            self.resourceArn = resourceArn
            self.tags = tags
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestMetricFilter: Hashable, Sendable, JSON.Coded {
        @Named("filterPattern")
        public var filterPattern: String
        @Named("logEventMessages")
        public var logEventMessages: [String]

        public init(filterPattern: String, logEventMessages: [String]) {
            self.filterPattern = filterPattern
            self.logEventMessages = logEventMessages
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestTransformer: Hashable, Sendable, JSON.Coded {
        @Named("transformerConfig")
        public var transformerConfig: [Amazon.CloudWatchLogs.Processor]
        @Named("logEventMessages")
        public var logEventMessages: [String]

        public init(transformerConfig: [Amazon.CloudWatchLogs.Processor], logEventMessages: [String]) {
            self.transformerConfig = transformerConfig
            self.logEventMessages = logEventMessages
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UntagLogGroup: Hashable, Sendable, JSON.Coded {
        @Named("logGroupName")
        public var logGroupName: String
        public var tags: [String]

        public init(logGroupName: String, tags: [String]) {
            self.logGroupName = logGroupName
            self.tags = tags
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UntagResource: Hashable, Sendable, JSON.Coded {
        @Named("resourceArn")
        public var resourceArn: String
        @Named("tagKeys")
        public var tagKeys: [String]

        public init(resourceArn: String, tagKeys: [String]) {
            self.resourceArn = resourceArn
            self.tagKeys = tagKeys
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAnomaly: Hashable, Sendable, JSON.Coded {
        @Named("anomalyDetectorArn")
        public var anomalyDetectorArn: String
        @Named("anomalyId")
        public var anomalyId: String?
        @Named("patternId")
        public var patternId: String?
        @Named("suppressionType")
        public var suppressionType: AmazonCloudWatchLogsContracts.API.Request.UpdateAnomaly.SuppressionType?
        @Named("suppressionPeriod")
        public var suppressionPeriod: Amazon.CloudWatchLogs.SuppressionPeriod?
        public var baseline: Bool?

        public init(
            anomalyDetectorArn: String,
            anomalyId: String? = nil,
            patternId: String? = nil,
            suppressionType: AmazonCloudWatchLogsContracts.API.Request.UpdateAnomaly.SuppressionType? = nil,
            suppressionPeriod: Amazon.CloudWatchLogs.SuppressionPeriod? = nil,
            baseline: Bool? = nil
        ) {
            self.anomalyDetectorArn = anomalyDetectorArn
            self.anomalyId = anomalyId
            self.patternId = patternId
            self.suppressionType = suppressionType
            self.suppressionPeriod = suppressionPeriod
            self.baseline = baseline
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDeliveryConfiguration: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("recordFields")
        public var recordFields: [String]?
        @Named("fieldDelimiter")
        public var fieldDelimiter: String?
        @Named("s3DeliveryConfiguration")
        public var s3DeliveryConfiguration: Amazon.CloudWatchLogs.S3DeliveryConfiguration?

        public init(id: String, recordFields: [String]? = nil, fieldDelimiter: String? = nil, s3DeliveryConfiguration: Amazon.CloudWatchLogs.S3DeliveryConfiguration? = nil) {
            self.id = id
            self.recordFields = recordFields
            self.fieldDelimiter = fieldDelimiter
            self.s3DeliveryConfiguration = s3DeliveryConfiguration
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateLogAnomalyDetector: Hashable, Sendable, JSON.Coded {
        @Named("anomalyDetectorArn")
        public var anomalyDetectorArn: String
        public var enabled: Bool
        @Named("evaluationFrequency")
        public var evaluationFrequency: AmazonCloudWatchLogsContracts.API.Request.UpdateLogAnomalyDetector.EvaluationFrequency?
        @Named("filterPattern")
        public var filterPattern: String?
        @Named("anomalyVisibilityTime")
        public var anomalyVisibilityTime: Int64?

        public init(
            anomalyDetectorArn: String,
            enabled: Bool,
            evaluationFrequency: AmazonCloudWatchLogsContracts.API.Request.UpdateLogAnomalyDetector.EvaluationFrequency? = nil,
            filterPattern: String? = nil,
            anomalyVisibilityTime: Int64? = nil
        ) {
            self.anomalyDetectorArn = anomalyDetectorArn
            self.enabled = enabled
            self.evaluationFrequency = evaluationFrequency
            self.filterPattern = filterPattern
            self.anomalyVisibilityTime = anomalyVisibilityTime
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateLookupTable: Hashable, Sendable, JSON.Coded {
        @Named("lookupTableArn")
        public var lookupTableArn: String
        public var description: String?
        @Named("tableBody")
        public var tableBody: String?
        @Named("queryId")
        public var queryId: String?
        @Named("kmsKeyId")
        public var kmsKeyId: String?

        public init(lookupTableArn: String, description: String? = nil, tableBody: String? = nil, queryId: String? = nil, kmsKeyId: String? = nil) {
            self.lookupTableArn = lookupTableArn
            self.description = description
            self.tableBody = tableBody
            self.queryId = queryId
            self.kmsKeyId = kmsKeyId
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateScheduledQuery: Hashable, Sendable, JSON.Coded {
        public var identifier: String
        @Named("queryLanguage")
        public var queryLanguage: AmazonCloudWatchLogsContracts.API.Request.UpdateScheduledQuery.QueryLanguage
        @Named("queryString")
        public var queryString: String
        @Named("scheduleExpression")
        public var scheduleExpression: String
        @Named("executionRoleArn")
        public var executionRoleArn: String
        public var description: String?
        @Named("logGroupIdentifiers")
        public var logGroupIdentifiers: [String]?
        public var timezone: String?
        @Named("startTimeOffset")
        public var startTimeOffset: Int64?
        @Named("endTimeOffset")
        public var endTimeOffset: Int64?
        @Named("destinationConfiguration")
        public var destinationConfiguration: Amazon.CloudWatchLogs.DestinationConfiguration?
        @Named("scheduleStartTime")
        public var scheduleStartTime: Int64?
        @Named("scheduleEndTime")
        public var scheduleEndTime: Int64?
        public var state: AmazonCloudWatchLogsContracts.API.Request.UpdateScheduledQuery.State?

        public init(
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
        ) {
            self.identifier = identifier
            self.queryLanguage = queryLanguage
            self.queryString = queryString
            self.scheduleExpression = scheduleExpression
            self.executionRoleArn = executionRoleArn
            self.description = description
            self.logGroupIdentifiers = logGroupIdentifiers
            self.timezone = timezone
            self.startTimeOffset = startTimeOffset
            self.endTimeOffset = endTimeOffset
            self.destinationConfiguration = destinationConfiguration
            self.scheduleStartTime = scheduleStartTime
            self.scheduleEndTime = scheduleEndTime
            self.state = state
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.CreateLogAnomalyDetector.EvaluationFrequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ONE_MIN": .oneMin
            case "FIVE_MIN": .fiveMin
            case "TEN_MIN": .tenMin
            case "FIFTEEN_MIN": .fifteenMin
            case "THIRTY_MIN": .thirtyMin
            case "ONE_HOUR": .oneHour
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oneMin: "ONE_MIN"
        case .fiveMin: "FIVE_MIN"
        case .tenMin: "TEN_MIN"
        case .fifteenMin: "FIFTEEN_MIN"
        case .thirtyMin: "THIRTY_MIN"
        case .oneHour: "ONE_HOUR"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.CreateLogAnomalyDetector {
    public enum EvaluationFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneMin
        case fiveMin
        case tenMin
        case fifteenMin
        case thirtyMin
        case oneHour
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.CreateLogGroup.LogGroupClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "INFREQUENT_ACCESS": .infrequentAccess
            case "DELIVERY": .delivery
            case "ESSENTIALS": .essentials
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .infrequentAccess: "INFREQUENT_ACCESS"
        case .delivery: "DELIVERY"
        case .essentials: "ESSENTIALS"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.CreateLogGroup {
    public enum LogGroupClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case infrequentAccess
        case delivery
        case essentials
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.CreateScheduledQuery.QueryLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CWLI": .cwli
            case "SQL": .sql
            case "PPL": .ppl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cwli: "CWLI"
        case .sql: "SQL"
        case .ppl: "PPL"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.CreateScheduledQuery.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.CreateScheduledQuery {
    public enum QueryLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cwli
        case sql
        case ppl
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.CreateScheduledQuery {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DeleteAccountPolicy.PolicyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_PROTECTION_POLICY": .dataProtectionPolicy
            case "SUBSCRIPTION_FILTER_POLICY": .subscriptionFilterPolicy
            case "FIELD_INDEX_POLICY": .fieldIndexPolicy
            case "TRANSFORMER_POLICY": .transformerPolicy
            case "METRIC_EXTRACTION_POLICY": .metricExtractionPolicy
            case "RETENTION_POLICY": .retentionPolicy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataProtectionPolicy: "DATA_PROTECTION_POLICY"
        case .subscriptionFilterPolicy: "SUBSCRIPTION_FILTER_POLICY"
        case .fieldIndexPolicy: "FIELD_INDEX_POLICY"
        case .transformerPolicy: "TRANSFORMER_POLICY"
        case .metricExtractionPolicy: "METRIC_EXTRACTION_POLICY"
        case .retentionPolicy: "RETENTION_POLICY"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DeleteAccountPolicy {
    public enum PolicyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataProtectionPolicy
        case subscriptionFilterPolicy
        case fieldIndexPolicy
        case transformerPolicy
        case metricExtractionPolicy
        case retentionPolicy
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeAccountPolicies.PolicyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_PROTECTION_POLICY": .dataProtectionPolicy
            case "SUBSCRIPTION_FILTER_POLICY": .subscriptionFilterPolicy
            case "FIELD_INDEX_POLICY": .fieldIndexPolicy
            case "TRANSFORMER_POLICY": .transformerPolicy
            case "METRIC_EXTRACTION_POLICY": .metricExtractionPolicy
            case "RETENTION_POLICY": .retentionPolicy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataProtectionPolicy: "DATA_PROTECTION_POLICY"
        case .subscriptionFilterPolicy: "SUBSCRIPTION_FILTER_POLICY"
        case .fieldIndexPolicy: "FIELD_INDEX_POLICY"
        case .transformerPolicy: "TRANSFORMER_POLICY"
        case .metricExtractionPolicy: "METRIC_EXTRACTION_POLICY"
        case .retentionPolicy: "RETENTION_POLICY"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeAccountPolicies {
    public enum PolicyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataProtectionPolicy
        case subscriptionFilterPolicy
        case fieldIndexPolicy
        case transformerPolicy
        case metricExtractionPolicy
        case retentionPolicy
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeConfigurationTemplates.DeliveryDestinationTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "S3": .s3
            case "CWL": .cwl
            case "FH": .fh
            case "XRAY": .xray
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .s3: "S3"
        case .cwl: "CWL"
        case .fh: "FH"
        case .xray: "XRAY"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeConfigurationTemplates {
    public enum DeliveryDestinationTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case s3
        case cwl
        case fh
        case xray
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeExportTasks.StatusCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CANCELLED": .cancelled
            case "COMPLETED": .completed
            case "FAILED": .failed
            case "PENDING": .pending
            case "PENDING_CANCEL": .pendingCancel
            case "RUNNING": .running
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancelled: "CANCELLED"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .pending: "PENDING"
        case .pendingCancel: "PENDING_CANCEL"
        case .running: "RUNNING"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeExportTasks {
    public enum StatusCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancelled
        case completed
        case failed
        case pending
        case pendingCancel
        case running
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeFieldIndexes.IndexCategories {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEFAULT": .`default`
            case "CUSTOM": .custom
            case "AUTO": .auto
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "DEFAULT"
        case .custom: "CUSTOM"
        case .auto: "AUTO"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeFieldIndexes {
    public enum IndexCategories: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case custom
        case auto
        case inactive
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeImportTaskBatches.BatchImportStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN_PROGRESS": .inProgress
            case "CANCELLED": .cancelled
            case "COMPLETED": .completed
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "IN_PROGRESS"
        case .cancelled: "CANCELLED"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeImportTaskBatches {
    public enum BatchImportStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case cancelled
        case completed
        case failed
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeImportTasks.ImportStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN_PROGRESS": .inProgress
            case "CANCELLED": .cancelled
            case "COMPLETED": .completed
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "IN_PROGRESS"
        case .cancelled: "CANCELLED"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeImportTasks {
    public enum ImportStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case cancelled
        case completed
        case failed
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeLogGroups.LogGroupClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "INFREQUENT_ACCESS": .infrequentAccess
            case "DELIVERY": .delivery
            case "ESSENTIALS": .essentials
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .infrequentAccess: "INFREQUENT_ACCESS"
        case .delivery: "DELIVERY"
        case .essentials: "ESSENTIALS"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeLogGroups {
    public enum LogGroupClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case infrequentAccess
        case delivery
        case essentials
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeLogStreams.OrderBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LogStreamName": .logStreamName
            case "LastEventTime": .lastEventTime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .logStreamName: "LogStreamName"
        case .lastEventTime: "LastEventTime"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeLogStreams {
    public enum OrderBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case logStreamName
        case lastEventTime
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeQueries.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Scheduled": .scheduled
            case "Running": .running
            case "Complete": .complete
            case "Failed": .failed
            case "Cancelled": .cancelled
            case "Timeout": .timeout
            case "Unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "Scheduled"
        case .running: "Running"
        case .complete: "Complete"
        case .failed: "Failed"
        case .cancelled: "Cancelled"
        case .timeout: "Timeout"
        case .unknown: "Unknown"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeQueries.QueryLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CWLI": .cwli
            case "SQL": .sql
            case "PPL": .ppl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cwli: "CWLI"
        case .sql: "SQL"
        case .ppl: "PPL"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeQueries {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case running
        case complete
        case failed
        case cancelled
        case timeout
        case unknown
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeQueries {
    public enum QueryLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cwli
        case sql
        case ppl
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeQueryDefinitions.QueryLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CWLI": .cwli
            case "SQL": .sql
            case "PPL": .ppl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cwli: "CWLI"
        case .sql: "SQL"
        case .ppl: "PPL"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeQueryDefinitions {
    public enum QueryLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cwli
        case sql
        case ppl
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeResourcePolicies.PolicyScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCOUNT": .account
            case "RESOURCE": .resource
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "ACCOUNT"
        case .resource: "RESOURCE"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.DescribeResourcePolicies {
    public enum PolicyScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case resource
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.GetScheduledQueryHistory.ExecutionStatuses {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Running": .running
            case "InvalidQuery": .invalidQuery
            case "Complete": .complete
            case "Failed": .failed
            case "Timeout": .timeout
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "Running"
        case .invalidQuery: "InvalidQuery"
        case .complete: "Complete"
        case .failed: "Failed"
        case .timeout: "Timeout"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.GetScheduledQueryHistory {
    public enum ExecutionStatuses: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case invalidQuery
        case complete
        case failed
        case timeout
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.ListAggregateLogGroupSummaries.LogGroupClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "INFREQUENT_ACCESS": .infrequentAccess
            case "DELIVERY": .delivery
            case "ESSENTIALS": .essentials
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .infrequentAccess: "INFREQUENT_ACCESS"
        case .delivery: "DELIVERY"
        case .essentials: "ESSENTIALS"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.ListAggregateLogGroupSummaries.GroupBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_SOURCE_NAME_TYPE_AND_FORMAT": .dataSourceNameTypeAndFormat
            case "DATA_SOURCE_NAME_AND_TYPE": .dataSourceNameAndType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataSourceNameTypeAndFormat: "DATA_SOURCE_NAME_TYPE_AND_FORMAT"
        case .dataSourceNameAndType: "DATA_SOURCE_NAME_AND_TYPE"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.ListAggregateLogGroupSummaries {
    public enum LogGroupClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case infrequentAccess
        case delivery
        case essentials
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.ListAggregateLogGroupSummaries {
    public enum GroupBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataSourceNameTypeAndFormat
        case dataSourceNameAndType
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.ListAnomalies.SuppressionState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUPPRESSED": .suppressed
            case "UNSUPPRESSED": .unsuppressed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .suppressed: "SUPPRESSED"
        case .unsuppressed: "UNSUPPRESSED"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.ListAnomalies {
    public enum SuppressionState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case suppressed
        case unsuppressed
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.ListIntegrations.IntegrationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROVISIONING": .provisioning
            case "ACTIVE": .active
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .provisioning: "PROVISIONING"
        case .active: "ACTIVE"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.ListIntegrations {
    public enum IntegrationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioning
        case active
        case failed
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.ListLogGroups.LogGroupClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "INFREQUENT_ACCESS": .infrequentAccess
            case "DELIVERY": .delivery
            case "ESSENTIALS": .essentials
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .infrequentAccess: "INFREQUENT_ACCESS"
        case .delivery: "DELIVERY"
        case .essentials: "ESSENTIALS"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.ListLogGroups {
    public enum LogGroupClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case infrequentAccess
        case delivery
        case essentials
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.ListScheduledQueries.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.ListScheduledQueries.ScheduleType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOMER_MANAGED": .customerManaged
            case "AWS_MANAGED": .awsManaged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customerManaged: "CUSTOMER_MANAGED"
        case .awsManaged: "AWS_MANAGED"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.ListScheduledQueries {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.ListScheduledQueries {
    public enum ScheduleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customerManaged
        case awsManaged
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.PutAccountPolicy.PolicyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_PROTECTION_POLICY": .dataProtectionPolicy
            case "SUBSCRIPTION_FILTER_POLICY": .subscriptionFilterPolicy
            case "FIELD_INDEX_POLICY": .fieldIndexPolicy
            case "TRANSFORMER_POLICY": .transformerPolicy
            case "METRIC_EXTRACTION_POLICY": .metricExtractionPolicy
            case "RETENTION_POLICY": .retentionPolicy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataProtectionPolicy: "DATA_PROTECTION_POLICY"
        case .subscriptionFilterPolicy: "SUBSCRIPTION_FILTER_POLICY"
        case .fieldIndexPolicy: "FIELD_INDEX_POLICY"
        case .transformerPolicy: "TRANSFORMER_POLICY"
        case .metricExtractionPolicy: "METRIC_EXTRACTION_POLICY"
        case .retentionPolicy: "RETENTION_POLICY"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.PutAccountPolicy {
    public enum PolicyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataProtectionPolicy
        case subscriptionFilterPolicy
        case fieldIndexPolicy
        case transformerPolicy
        case metricExtractionPolicy
        case retentionPolicy
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.PutDeliveryDestination.OutputFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "plain": .plain
            case "w3c": .w3c
            case "raw": .raw
            case "parquet": .parquet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .plain: "plain"
        case .w3c: "w3c"
        case .raw: "raw"
        case .parquet: "parquet"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.PutDeliveryDestination.DeliveryDestinationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "S3": .s3
            case "CWL": .cwl
            case "FH": .fh
            case "XRAY": .xray
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .s3: "S3"
        case .cwl: "CWL"
        case .fh: "FH"
        case .xray: "XRAY"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.PutDeliveryDestination {
    public enum OutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case plain
        case w3c
        case raw
        case parquet
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.PutDeliveryDestination {
    public enum DeliveryDestinationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case s3
        case cwl
        case fh
        case xray
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.PutIntegration.IntegrationType {
    public var description: String { rawValue }
}

extension AmazonCloudWatchLogsContracts.API.Request.PutIntegration {
    public enum IntegrationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case opensearch = "OPENSEARCH"
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.PutQueryDefinition.QueryLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CWLI": .cwli
            case "SQL": .sql
            case "PPL": .ppl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cwli: "CWLI"
        case .sql: "SQL"
        case .ppl: "PPL"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.PutQueryDefinition {
    public enum QueryLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cwli
        case sql
        case ppl
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.PutStorageTierPolicy.StorageTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "INTELLIGENT_TIERING": .intelligentTiering
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .intelligentTiering: "INTELLIGENT_TIERING"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.PutStorageTierPolicy {
    public enum StorageTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case intelligentTiering
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.PutSubscriptionFilter.Distribution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Random": .random
            case "ByLogStream": .byLogStream
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .random: "Random"
        case .byLogStream: "ByLogStream"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.PutSubscriptionFilter {
    public enum Distribution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case random
        case byLogStream
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.StartQuery.QueryLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CWLI": .cwli
            case "SQL": .sql
            case "PPL": .ppl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cwli: "CWLI"
        case .sql: "SQL"
        case .ppl: "PPL"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.StartQuery {
    public enum QueryLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cwli
        case sql
        case ppl
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.UpdateAnomaly.SuppressionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LIMITED": .limited
            case "INFINITE": .infinite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .limited: "LIMITED"
        case .infinite: "INFINITE"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.UpdateAnomaly {
    public enum SuppressionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case limited
        case infinite
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.UpdateLogAnomalyDetector.EvaluationFrequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ONE_MIN": .oneMin
            case "FIVE_MIN": .fiveMin
            case "TEN_MIN": .tenMin
            case "FIFTEEN_MIN": .fifteenMin
            case "THIRTY_MIN": .thirtyMin
            case "ONE_HOUR": .oneHour
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oneMin: "ONE_MIN"
        case .fiveMin: "FIVE_MIN"
        case .tenMin: "TEN_MIN"
        case .fifteenMin: "FIFTEEN_MIN"
        case .thirtyMin: "THIRTY_MIN"
        case .oneHour: "ONE_HOUR"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.UpdateLogAnomalyDetector {
    public enum EvaluationFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneMin
        case fiveMin
        case tenMin
        case fifteenMin
        case thirtyMin
        case oneHour
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.UpdateScheduledQuery.QueryLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CWLI": .cwli
            case "SQL": .sql
            case "PPL": .ppl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cwli: "CWLI"
        case .sql: "SQL"
        case .ppl: "PPL"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.UpdateScheduledQuery.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.UpdateScheduledQuery {
    public enum QueryLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cwli
        case sql
        case ppl
        case other(String)
    }
}

extension AmazonCloudWatchLogsContracts.API.Request.UpdateScheduledQuery {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
