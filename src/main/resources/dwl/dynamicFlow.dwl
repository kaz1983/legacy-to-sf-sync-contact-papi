%dw 2.0
var contact = vars.propertiesVars.common.tableName.contact 
var addr = vars.propertiesVars.common.tableName.address
var phone = vars.propertiesVars.common.tableName.phone 
var relationship = vars.propertiesVars.common.tableName.relationship 
var planningGroup = vars.propertiesVars.common.tableName.planningGroup 

output application/json
---
if (contact contains(trim(upper(vars.requestHeaders.tableName)))) vars.propertiesVars.common.flowName.contact.process
else if (addr contains(trim(upper(vars.requestHeaders.tableName)))) vars.propertiesVars.common.flowName.address.process
else if (phone contains(trim(upper(vars.requestHeaders.tableName)))) vars.propertiesVars.common.flowName.phone.process
else if (relationship contains(trim(upper(vars.requestHeaders.tableName)))) vars.propertiesVars.common.flowName.relationship
else if (planningGroup contains(trim(upper(vars.requestHeaders.tableName)))) vars.propertiesVars.common.flowName.planningGroup
else "tableName field is Empty"