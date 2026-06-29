Feature: Mock Server cho Resources

  Background:
    * def resourceList =
      """
      [
        { id: 1, name: 'cerulean',  year: 2000, color: '#98B2D1', pantone_value: '15-1247' },
        { id: 2, name: 'fuchsia rose', year: 2001, color: '#C74375', pantone_value: '17-2031' },
        { id: 3, name: 'true red',  year: 2002, color: '#BF1932', pantone_value: '19-1664' }
      ]
      """

  Scenario: pathMatches('/api/unknown') && methodIs('get')
    * def response = { data: #(resourceList) }
    * def responseStatus = 200

  Scenario: pathMatches('/api/unknown/{id}') && methodIs('get')
    * def rid = pathParams.id * 1
    * def found = karate.filter(resourceList, function(r){ return r.id == rid })
    * def response = found.length > 0 ? { data: found[0] } : { error: 'not found' }
    * def responseStatus = found.length > 0 ? 200 : 404