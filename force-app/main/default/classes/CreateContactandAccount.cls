public class CreateContactandAccount {
    @InvocableMethod
    public static void createContactAndAccount(List<ContactAccountWrapper> requestList) {
        List<Account> accountsToInsert = new List<Account>();
        List<Contact> contactsToInsert = new List<Contact>();
        List<AccountContactRole> rolesToInsert = new List<AccountContactRole>();

        for (ContactAccountWrapper request : requestList) {
            // Create Account
            Account acc = new Account();
            acc.Name = 'Default Account Name'; // You can customize this as needed
            accountsToInsert.add(acc);

            // Create Contact
            Contact con = new Contact();
            con.LastName = request.contactLastName;
            con.Email = request.contactEmail;
            contactsToInsert.add(con);
        }

        // Insert Accounts
        if (!accountsToInsert.isEmpty()) {
            insert accountsToInsert;
        }

        // Associate Contacts with Accounts
        for (Integer i = 0; i < contactsToInsert.size(); i++) {
            contactsToInsert[i].AccountId = accountsToInsert[i].Id;
        }

        // Insert Contacts
        if (!contactsToInsert.isEmpty()) {
            insert contactsToInsert;
        }

        // Create AccountContactRole
        for (Integer i = 0; i < contactsToInsert.size(); i++) {
            AccountContactRole acr = new AccountContactRole();
            acr.ContactId = contactsToInsert[i].Id;
            acr.AccountId = accountsToInsert[i].Id;
            acr.Role = 'Business User'; // Set the role as needed
            rolesToInsert.add(acr);
        }

        // Insert AccountContactRole
        if (!rolesToInsert.isEmpty()) {
            insert rolesToInsert;
        }
    }

    public class ContactAccountWrapper {
        @InvocableVariable
        public String contactLastName;
        @InvocableVariable
        public String contactEmail;
    }
}