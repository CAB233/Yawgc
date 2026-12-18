{
  route: {
    rules: [
      {
        // https://github.com/telegramdesktop/tdesktop/issues/28453
        rule_set: 'ip/telegram',
        port: 80,
        action: 'reject',
        method: 'drop',
      },
      {
        rule_set: [
          'domain/adguard-dns-filter',
          'domain/awavenue-ads-rule',
        ],
        action: 'reject',
      },
    ] + (
      // pre-matching before sniffing and requires tun and fakeip
      if (!std.extVar('sniff')) then [] else [
        {
          action: 'sniff',
        },
      ]
    ) + [
      {
        port: 53,
        action: 'hijack-dns',
      },
      {
        // Private IPs are directly bypassed by the kernel during the prematch.
        // Even in global mode, it won't accidentally use a proxy.
        rule_set: 'ip/private',
        action: 'bypass',
        outbound: '直连',
      },
      {
        clash_mode: '全局',
        outbound: '代理',
      },
      {
        port: 123,
        network: 'udp',
        action: 'bypass',
        outbound: '直连',
      },
      {
        // Now only for Steam download
        // https://www.dogfight360.com/blog/knowledge-base/fix_steamdl_region/
        domain_suffix: [
          '.cm.steampowered.com',
          '.steamserver.net',
        ],
        action: 'bypass',
        outbound: '直连',
      },
      {
        rule_set: 'domain/geolocation-!cn',
        port: 443,
        network: 'udp',
        action: 'reject',
      },
      {
        rule_set: 'domain/geolocation-!cn',
        outbound: '代理',
      },
      {
        action: 'resolve',
      },
      {
        rule_set: [
          'ip/private',
          'ip/cn',
        ],
        action: 'bypass',
        outbound: '直连',
      },
      {
        port: 443,
        network: 'udp',
        action: 'reject',
      },
    ],
  },
}
