from nepse import Nepse

nepse = Nepse()
nepse.setTLSVerification(False)

print(nepse.getCompanyList())