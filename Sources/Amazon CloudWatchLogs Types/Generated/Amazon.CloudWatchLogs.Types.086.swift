import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.CloudWatchLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Processor: Hashable, Sendable, JSON.Coded {
        @Named("addKeys")
        public var addKeys: Amazon.CloudWatchLogs.AddKeys?
        @Named("copyValue")
        public var copyValue: Amazon.CloudWatchLogs.CopyValue?
        public var csv: Amazon.CloudWatchLogs.CSV?
        @Named("dateTimeConverter")
        public var dateTimeConverter: Amazon.CloudWatchLogs.DateTimeConverter?
        @Named("deleteKeys")
        public var deleteKeys: Amazon.CloudWatchLogs.DeleteKeys?
        public var grok: Amazon.CloudWatchLogs.Grok?
        @Named("listToMap")
        public var listToMap: Amazon.CloudWatchLogs.ListToMap?
        @Named("lowerCaseString")
        public var lowerCaseString: Amazon.CloudWatchLogs.LowerCaseString?
        @Named("moveKeys")
        public var moveKeys: Amazon.CloudWatchLogs.MoveKeys?
        @Named("parseCloudfront")
        public var parseCloudfront: Amazon.CloudWatchLogs.ParseCloudfront?
        @Named("parseJSON")
        public var parseJson: Amazon.CloudWatchLogs.ParseJSON?
        @Named("parseKeyValue")
        public var parseKeyValue: Amazon.CloudWatchLogs.ParseKeyValue?
        @Named("parseRoute53")
        public var parseRoute53: Amazon.CloudWatchLogs.ParseRoute53?
        @Named("parseToOCSF")
        public var parseToOcsf: Amazon.CloudWatchLogs.ParseToOCSF?
        @Named("parsePostgres")
        public var parsePostgres: Amazon.CloudWatchLogs.ParsePostgres?
        @Named("parseVPC")
        public var parseVpc: Amazon.CloudWatchLogs.ParseVPC?
        @Named("parseWAF")
        public var parseWaf: Amazon.CloudWatchLogs.ParseWAF?
        @Named("renameKeys")
        public var renameKeys: Amazon.CloudWatchLogs.RenameKeys?
        @Named("splitString")
        public var splitString: Amazon.CloudWatchLogs.SplitString?
        @Named("substituteString")
        public var substituteString: Amazon.CloudWatchLogs.SubstituteString?
        @Named("trimString")
        public var trimString: Amazon.CloudWatchLogs.TrimString?
        @Named("typeConverter")
        public var typeConverter: Amazon.CloudWatchLogs.TypeConverter?
        @Named("upperCaseString")
        public var upperCaseString: Amazon.CloudWatchLogs.UpperCaseString?

        @inline(never)
        public init(
            addKeys: Amazon.CloudWatchLogs.AddKeys? = nil,
            copyValue: Amazon.CloudWatchLogs.CopyValue? = nil,
            csv: Amazon.CloudWatchLogs.CSV? = nil,
            dateTimeConverter: Amazon.CloudWatchLogs.DateTimeConverter? = nil,
            deleteKeys: Amazon.CloudWatchLogs.DeleteKeys? = nil,
            grok: Amazon.CloudWatchLogs.Grok? = nil,
            listToMap: Amazon.CloudWatchLogs.ListToMap? = nil,
            lowerCaseString: Amazon.CloudWatchLogs.LowerCaseString? = nil,
            moveKeys: Amazon.CloudWatchLogs.MoveKeys? = nil,
            parseCloudfront: Amazon.CloudWatchLogs.ParseCloudfront? = nil,
            parseJson: Amazon.CloudWatchLogs.ParseJSON? = nil,
            parseKeyValue: Amazon.CloudWatchLogs.ParseKeyValue? = nil,
            parseRoute53: Amazon.CloudWatchLogs.ParseRoute53? = nil,
            parseToOcsf: Amazon.CloudWatchLogs.ParseToOCSF? = nil,
            parsePostgres: Amazon.CloudWatchLogs.ParsePostgres? = nil,
            parseVpc: Amazon.CloudWatchLogs.ParseVPC? = nil,
            parseWaf: Amazon.CloudWatchLogs.ParseWAF? = nil,
            renameKeys: Amazon.CloudWatchLogs.RenameKeys? = nil,
            splitString: Amazon.CloudWatchLogs.SplitString? = nil,
            substituteString: Amazon.CloudWatchLogs.SubstituteString? = nil,
            trimString: Amazon.CloudWatchLogs.TrimString? = nil,
            typeConverter: Amazon.CloudWatchLogs.TypeConverter? = nil,
            upperCaseString: Amazon.CloudWatchLogs.UpperCaseString? = nil
        ) {
            self.addKeys = addKeys
            self.copyValue = copyValue
            self.csv = csv
            self.dateTimeConverter = dateTimeConverter
            self.deleteKeys = deleteKeys
            self.grok = grok
            self.listToMap = listToMap
            self.lowerCaseString = lowerCaseString
            self.moveKeys = moveKeys
            self.parseCloudfront = parseCloudfront
            self.parseJson = parseJson
            self.parseKeyValue = parseKeyValue
            self.parseRoute53 = parseRoute53
            self.parseToOcsf = parseToOcsf
            self.parsePostgres = parsePostgres
            self.parseVpc = parseVpc
            self.parseWaf = parseWaf
            self.renameKeys = renameKeys
            self.splitString = splitString
            self.substituteString = substituteString
            self.trimString = trimString
            self.typeConverter = typeConverter
            self.upperCaseString = upperCaseString
        }
    }
}
