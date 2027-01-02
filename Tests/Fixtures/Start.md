`swift run --traits Generator "Amazon CloudWatch Logs Generator" generate` writes the description and the code again, and `coverage` in the place of `generate` lists what is missing.

`Amazon.CloudWatchLogs.client(credential:region:now:over:)` signs each call. `startLiveTail` and `getLogObject` go to the host with the prefix `stream-` by themselves.
