{
  dns: {
    rules: [
      {
        // reject AAAA when real IPv6 is unavailable
        type: 'logical',
        mode: 'and',
        rules: [
          {
            query_type: 'AAAA',
          },
          {
            default_interface_address: '2000::/3',
            invert: true,
          },
        ],
        action: 'reject',
      },
      {
        // Domain for testing：cloudflare-ech.com, crypto.cloudflare.com
        type: 'logical',
        mode: 'and',
        rules: [
          {
            domain: 'cloudflare-ech.com',
            invert: true,
          },
          {
            query_type: [
              'SVCB',
              'HTTPS',
            ],
          },
        ],
        action: 'predefined',
        rcode: 'NOERROR',
      },
      // AdGuard Home responds with zero IP address as a default.
      {
        rule_set: [
          'domain/adguard-dns-filter',
          'domain/awavenue-ads-rule',
        ],
        query_type: 'A',
        action: 'predefined',
        answer: [
          '*. 3600 IN A 0.0.0.0',
        ],
      },
      {
        rule_set: [
          'domain/adguard-dns-filter',
          'domain/awavenue-ads-rule',
        ],
        query_type: 'AAAA',
        action: 'predefined',
        answer: [
          '*. 3600 IN AAAA ::',
        ],
      },
      {
        rule_set: [
          'domain/adguard-dns-filter',
          'domain/awavenue-ads-rule',
        ],
        action: 'predefined',
        rcode: 'NOERROR',
      },
      {
        // Must realip
        rule_set: [
          'domain/private',
        ],
        server: 'dns-local',
      },
      {
        query_type: [
          'A',
          'AAAA',
        ],
        rewrite_ttl: 1,
        server: 'dns-fakeip',
      },
      {
        clash_mode: '全局',
        server: 'dns-google',
      },
      {
        // Must resolve directly
        domain: 'cloudflare-ech.com',
        server: 'dns-local',
      },
      // Ref: https://crzidea.com/#/article/introducing-crzidea-doh
      {
        rule_set: 'domain/geolocation-!cn',
        invert: true,
        action: 'evaluate',
        server: 'dns-google',
        client_subnet: '42.159.128.1/32',
      },
      {
        match_response: true,
        rule_set: 'ip/cn',
        action: 'respond',
      },
    ],
  },
}
