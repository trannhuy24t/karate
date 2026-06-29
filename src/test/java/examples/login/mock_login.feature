Feature: Mock Server cho Login

  Scenario: pathMatches('/api/login') && methodIs('post')
    * def hasEmail = request.email != null && request.email != ''
    * def hasPassword = request.password != null && request.password != ''
    * def response = hasEmail && hasPassword ? { token: 'QpwL5tke4Pnpja7X4' } : (!hasEmail ? { error: 'Missing email' } : { error: 'Missing password' })
    * def responseStatus = hasEmail && hasPassword ? 200 : 400
    