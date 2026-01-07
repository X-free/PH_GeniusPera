//
//  GeniusContactAuthTool.swift
//  GeniusPera
//
//  Created by lian on 2025/5/1.
//

import Foundation
import Contacts
import ContactsUI

@objcMembers class GeniusContactAuthTool: NSObject {
    
    static let share = GeniusContactAuthTool()
    
    let dataTool = HighPeraDataTool()
    
    func geniusContactAuth(complet: ((Bool)-> Void)?) {
        
        let status = CNContactStore.authorizationStatus(for: .contacts)
        
        if status == .notDetermined {
            requeContacAuth(complet: complet)
            return
        }
        
        if #available(iOS 18.0, *) {
            complet?(status == .authorized || status == .limited)
            fetchContacts()

        } else {
            complet?(status == .authorized)
            fetchContacts()
        }
        
        guard status == .authorized else {
            contactSetting()
            return
        }
        
    }
    
    func requeContacAuth(complet: ((Bool)-> Void)?) {
        let contactStore = CNContactStore()
        contactStore.requestAccess(for: .contacts) { granted, error in
            DispatchQueue.main.async {
                if granted {
                    self.fetchContacts()
                }
                complet?(granted)
            }
        }
        
    }
    
    func fetchContacts() {
        let contactStore = CNContactStore()
        let predicate = NSPredicate(value: true)
        let keysToFetch = [
            CNContactGivenNameKey as CNKeyDescriptor,
            CNContactFamilyNameKey as CNKeyDescriptor,
            CNContactPhoneNumbersKey as CNKeyDescriptor
        ]
        
        let fetchRequest = CNContactFetchRequest.init(keysToFetch: keysToFetch)
        
        let contactArr = NSMutableArray()
        
        do {
           
            try contactStore.enumerateContacts(with: fetchRequest) { (contact, _) in
                
                var contct: [String: String] = [:]
                
                let phoneNumbers = contact.phoneNumbers
                var phoneArr = [String]()
                for phoneNumber in phoneNumbers {
                    phoneArr.append(phoneNumber.value.stringValue)
                }
                
                let name = contact.givenName + " " + contact.familyName
                
                contct.updateValue(name, forKey: "calgaryherald")
                contct.updateValue(phoneArr.joined(separator: ","), forKey: "site")
                
                contactArr.add(contct)
            }
            
            
        } catch {
            print("Failed to fetch contacts: \(error)")
        }
        
        guard let jsonData = try? JSONSerialization.data(withJSONObject: contactArr) else { return }
        if let jsonString = String(data: jsonData, encoding: .utf8) {

            
            dataTool.highPeraData(path: "banner/online", params: ["statementmobile": jsonString]) { s in
                
            }

            
        }
        
        
    }
    
    private func contactSetting() {
        let alertVC = UIAlertController.init(title: "Access restricted", message: "You have denied the address book permission and cannot select emergency contacts. Please go to settings to turn it on.", preferredStyle: .alert)
        let action = UIAlertAction.init(title: "Settings", style: .default) {[weak self] _ in
            if let url = URL(string: UIApplication.openSettingsURLString) {
                if UIApplication.shared.canOpenURL(url) {
                    UIApplication.shared.open(url, options: [:], completionHandler: nil)
                }
            }
        }
        alertVC.addAction(action)
        let cancelAction = UIAlertAction.init(title: "Cancel", style: .default) { _ in }
        alertVC.addAction(cancelAction)
        topMostViewController().present(alertVC, animated: true)
        
    }
    
}
