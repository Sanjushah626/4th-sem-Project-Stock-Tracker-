from nepse import Nepse
import json

nepse = Nepse()
nepse.setTLSVerification(False)  # temporary fix for SSL
data = nepse.getCompanyList()    # test with company list
print(json.dumps(data))

