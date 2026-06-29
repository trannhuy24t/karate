Feature: Mock Server cho Users

  Background:
    * def userList =
      """
      [
        { id: 1, email: 'george.bluth@reqres.in',   first_name: 'George',  last_name: 'Bluth'   },
        { id: 2, email: 'janet.weaver@reqres.in',   first_name: 'Janet',   last_name: 'Weaver'  },
        { id: 3, email: 'emma.wong@reqres.in',      first_name: 'Emma',    last_name: 'Wong'    }
      ]
      """

  Scenario: pathMatches('/api/users') && methodIs('get')
    * def response = { data: #(userList), page: 1, total: 3 }
    * def responseStatus = 200

  Scenario: pathMatches('/api/users/{id}') && methodIs('get')
    * def uid = pathParams.id * 1
    * def found = karate.filter(userList, function(u){ return u.id == uid })
    * def response = found.length > 0 ? { data: found[0] } : { error: 'not found' }
    * def responseStatus = found.length > 0 ? 200 : 404

  Scenario: pathMatches('/api/users') && methodIs('post')
    * def response = { id: '999', name: request.name, job: request.job, createdAt: '2026-06-30' }
    * def responseStatus = 201

  Scenario: pathMatches('/api/users/{id}') && methodIs('put')
    * def response = { name: request.name, job: request.job, updatedAt: '2026-06-30' }
    * def responseStatus = 200

  Scenario: pathMatches('/api/users/{id}') && methodIs('delete')
    * def response = ''
    * def responseStatus = 204