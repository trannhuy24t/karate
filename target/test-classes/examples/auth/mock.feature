Feature: Mock Server Toan Dien cho ReqRes

  Background:
    * def users = { '1': { id: 1, email: 'george.bluth@reqres.in' }, '2': { id: 2, email: 'janet.weaver@reqres.in' } }

  Scenario: pathMatches('/api/register') && methodIs('post')
    * def hasEmail = request.email != null && request.email != ''
    * def hasPassword = request.password != null && request.password != ''
    * def response = hasEmail && hasPassword ? { token: 'QpwL5tke4Pnpja7X4' } : (!hasEmail ? { error: 'Missing email' } : { error: 'Missing password' })
    * def responseStatus = hasEmail && hasPassword ? 200 : 400

  Scenario: pathMatches('/api/login') && methodIs('post')
    * def hasEmail = request.email != null && request.email != ''
    * def hasPassword = request.password != null && request.password != ''
    * def response = hasEmail && hasPassword ? { token: 'QpwL5tke4Pnpja7X4' } : (!hasEmail ? { error: 'Missing email' } : { error: 'Missing password' })
    * def responseStatus = hasEmail && hasPassword ? 200 : 400

  Scenario: pathMatches('/api/users/{id}') && methodIs('get')
    * def user = users[pathParams.id]
    * def response = user ? { data: user } : { error: 'not found' }
    * def responseStatus = user ? 200 : 404