# amazon-cloudwatch-logs

An unofficial interface for the Amazon API. Not affiliated with Amazon.

Amazon's CloudWatch Logs as a typed Swift interface.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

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

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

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

`Tests/Fixtures/smithy.json` is Amazon's own model of the service, 118 operations, copied unchanged from [aws/api-models-aws](https://github.com/aws/api-models-aws/blob/2db75858fb106a3570a7f936172e785c7b2f12c1/models/cloudwatch-logs/service/2014-03-28/cloudwatch-logs-2014-03-28.json). It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`, with Amazon's notice in `Tests/Fixtures/NOTICE`; so does `Tests/Fixtures/openapi.json`, which [amazon-smithy](https://github.com/rule-codes/amazon-smithy) makes from it. The licences of this package cover only what we add. This package is independent of Amazon, which neither makes nor endorses it. The model gives no examples, so the tests use requests and replies written for them.

`swift run --traits Generator "Amazon CloudWatch Logs Generator" generate` writes the description and the code again, and `coverage` in the place of `generate` lists what is missing.

`Amazon.CloudWatchLogs.client(credential:region:now:over:)` signs each call. `startLiveTail` and `getLogObject` go to the host with the prefix `stream-` by themselves.
