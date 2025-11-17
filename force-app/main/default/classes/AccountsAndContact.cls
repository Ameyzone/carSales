public class AccountsAndContact {
    
    //1. Scenario: Find Accounts with Multiple Contacts
 
    public static Set<Account> findAccountsWithMultipleContacts(List<Account> accounts) {
        // Map to track the number of contacts for each account
        Map<Id, Integer> accountContactCountMap = new Map<Id, Integer>();
        Set<Account> accountsWithMultipleContacts = new Set<Account>();

        // Query to get contacts related to the provided accounts
        List<Contact> contacts = [SELECT AccountId FROM Contact WHERE AccountId IN :accounts];

        // Count the number of contacts for each account
        for (Contact contact : contacts) {
            if (accountContactCountMap.containsKey(contact.AccountId)) {
                accountContactCountMap.put(contact.AccountId, accountContactCountMap.get(contact.AccountId) + 1);
            } else {
                accountContactCountMap.put(contact.AccountId, 1);
            }
        }

        // Identify accounts with more than one contact
        for (Account account : accounts) {
            if (accountContactCountMap.containsKey(account.Id) && accountContactCountMap.get(account.Id) > 1) {
                accountsWithMultipleContacts.add(account);
            }
        }

        return accountsWithMultipleContacts;
    }

    //2. Scenario: Retrieve Contacts by Industry
    
    
    public static List<Contact> getContactsByIndustry(List<Account> accounts, String industry) {
        // Map to store contacts by industry
        Map<String, List<Contact>> contactsByIndustry = new Map<String, List<Contact>>();
        List<Contact> contactsInIndustry = new List<Contact>();

        // Query to get contacts related to the provided accounts
        List<Contact> contacts = [SELECT Id, AccountId, Account.Industry FROM Contact WHERE AccountId IN :accounts];

        // Populate the map with contacts categorized by industry
        for (Contact contact : contacts) {
            String accountIndustry = contact.Account.Industry;
            if (!contactsByIndustry.containsKey(accountIndustry)) {
                contactsByIndustry.put(accountIndustry, new List<Contact>());
            }
            contactsByIndustry.get(accountIndustry).add(contact);
        }

        // Retrieve contacts for the specified industry
        if (contactsByIndustry.containsKey(industry)) {
            contactsInIndustry = contactsByIndustry.get(industry);
        }

        return contactsInIndustry;
    }


    
//Task:3 Scenario: Calculate Total Revenue for Accounts

    public static Decimal calculateTotalRevenue(List<Account> accounts) {
        // Initialize total revenue to zero
        Decimal totalRevenue = 0;
        
        // Check if the accounts list is not null and not empty
        if (accounts != null && !accounts.isEmpty()) {
            // Iterate through the list of accounts
            for (Account acc : accounts) {
                // Check if the AnnualRevenue field is not null
                if (acc.AnnualRevenue != null) {
                    // Add the AnnualRevenue to the total revenue
                    totalRevenue += acc.AnnualRevenue;
                }
            }
        }
        
        // Return the total revenue
        return totalRevenue;
    }
    
    
    
//4. Scenario: Finding Accounts Without Contacts
    public static Set<Account> findAccountsWithoutContacts(List<Account> accounts) {
        // Initialize a set to store accounts without contacts
        Set<Account> accountsWithoutContacts = new Set<Account>();

        // Check if the accounts list is not null or empty
        if (accounts != null && !accounts.isEmpty()) {
            // Iterate through each account
            for (Account acc : accounts) {
                // Check if the account has no contacts
                if (acc.Contacts == null || acc.Contacts.isEmpty()) {
                    // Add the account to the set
                    accountsWithoutContacts.add(acc);
                }
            }
        }

        // Return the set of accounts without contacts
        return accountsWithoutContacts;
    }

    
    
    
}