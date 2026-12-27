public import Amazon_CloudWatch_Logs

extension Amazon.CloudWatchLogs.API {
    public enum Laws {}
}

extension Amazon.CloudWatchLogs.API.Laws {
    public static func reads(_ call: Amazon.CloudWatchLogs.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.CloudWatchLogs.API.router)
    }
}
