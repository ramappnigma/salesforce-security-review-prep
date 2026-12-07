global with sharing class SearchService {

    global static List<Account> searchAccounts(String term) {
        String q = 'SELECT Id, Name FROM Account WHERE Name LIKE \'%' + term + '%\'';
        List<Account> results = Database.query(q);
        return results;
    }
}
