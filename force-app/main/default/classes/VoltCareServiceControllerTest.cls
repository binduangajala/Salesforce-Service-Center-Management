@IsTest
private class VoltCareServiceControllerTest {

    @IsTest
    static void testGetRecentCases() {

        Test.startTest();

        List<Case> results =
            VoltCareServiceController.getRecentCases();

        Test.stopTest();

        System.assertNotEquals(null, results);
    }
}