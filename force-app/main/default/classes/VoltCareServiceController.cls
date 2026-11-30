public with sharing class VoltCareServiceController {

    @AuraEnabled(cacheable=true)
    public static List<Case> getRecentCases() {

        return [
            SELECT Id, CaseNumber, Subject, Status, Priority, CreatedDate
            FROM Case
            WITH USER_MODE
            ORDER BY CreatedDate DESC
            LIMIT 50
        ];
    }
}