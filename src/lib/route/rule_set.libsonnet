{
  route: {
    rule_set: [
      {
        tag: 'domain/adguard-dns-filter',
        type: 'remote',
        url: 'https://testingcf.jsdelivr.net/gh/jinndi/adguard-filter-list-srs@main/adguard-filter-list.srs',
      },
      {
        tag: 'domain/awavenue-ads-rule',
        type: 'remote',
        url: 'https://testingcf.jsdelivr.net/gh/TG-Twilight/AWAvenue-Ads-Rule@main/Filters/AWAvenue-Ads-Rule-Singbox.json',
      },
      {
        tag: 'domain/geolocation-!cn',
        type: 'remote',
        url: 'https://testingcf.jsdelivr.net/gh/CAB233/sing-geosite-lite@rule-set/geosite-geolocation-!cn.srs',
      },
      {
        tag: 'domain/private',
        type: 'remote',
        url: 'https://testingcf.jsdelivr.net/gh/CAB233/sing-geosite-lite@rule-set/geosite-private.srs',
      },
      {
        tag: 'ip/cn',
        type: 'remote',
        url: 'https://testingcf.jsdelivr.net/gh/duakc/geoip@release/srs/cn.srs',
      },
      {
        tag: 'ip/telegram',
        type: 'remote',
        url: 'https://testingcf.jsdelivr.net/gh/Loyalsoldier/geoip@release/srs/telegram.srs',
      },
      {
        tag: 'ip/private',
        type: 'inline',
        rules: [
          {
            ip_cidr: [
              '0.0.0.0/8',
              '10.0.0.0/8',
              '100.64.0.0/10',
              '127.0.0.0/8',
              '169.254.0.0/16',
              '172.16.0.0/12',
              '192.168.0.0/16',
              '224.0.0.0/3',
              '::/128',
              '::1/128',
              'fc00::/7',
              'fe80::/10',
              'ff00::/8',
            ],
          },
        ],
      },
    ],
  },
}
