global with sharing class SearchService {

    global static List<Account> searchAccounts(String term) {
        Map<String, Object> binds = new Map<String, Object>{ 'term' => '%' + term + '%' };
        List<Account> results = Database.queryWithBinds(
            'SELECT Id, Name FROM Account WHERE Name LIKE :term',
            binds,
            AccessLevel.USER_MODE
        );
        return results;
    }
}
