(function () {
  const protocolStr = document.location.protocol
  let socketWs = 'ws:'
  if (protocolStr === 'https:') {
    socketWs = 'wss:'
  }
  const ip = '//{{ LOCAL_SERVER_ADDRESS }}'
  window['conf'] = {
    VUE_APP_PREVIEW: false,
    VUE_APP_SYSTEM_URL: ip + '/system',
    VUE_APP_COMPONENTS_URL: ip + '/components',
    VUE_APP_API_BASIC_URL: ip + '/basic',
    VUE_APP_API_VULNERABILITY_URL: ip + '/vulnerability',
    VUE_APP_API_INFOASSETS_URL: ip + '/infoAssets',
    VUE_APP_API_NETWORKMAPPING_URL: ip + '/networkMapping',
    VUE_APP_API_THREATINTELLIGENCE_URL: ip + '/threatIntelligence',
    VUE_APP_API_RISKWARNING_URL: ip + '/riskWarning',
    VUE_APP_API_MAINTAIN_URL: ip + '/maintain',
    VUE_APP_API_PORTRAITRETRIEVAL_URL: ip + '/portraitretrieval',
    VUE_APP_API_OTHER_URL: ip + '/other',
    VUE_APP_API_COLLECT_URL: ip + '/collect',
    VUE_APP_API_PEAR_URL: ip + '/pearFront',
    VUE_APP_API_LEAK_URL: ip + '/leak',
    VUE_APP_API_ONECLICK_URL: ip + '/oneClick',
    VUE_APP_API_MAIL_URL: ip + '/mail',
    VUE_APP_API_CHART_URL: ip + '/chart',
    VUE_APP_API_GM16_URL: ip + '/topology',
    VUE_APP_API_ASSETLEAK_URL: ip + '/assetLeak',
    VUE_APP_API_TAXUS_URL: ip + '/taxus',

    VUE_APP_PROVINCE: '{{APP_PROVINCE}}',
    VUE_APP_TITLE: '{{ APP_TITLE }}',
    VUE_APP_PLATFORM: 'tietong_nologo',
    VUE_APP_SOCKETURL: socketWs + '//{{ LOCAL_SERVER_ADDRESS }}',
    VUE_APP_LOGINMODE: 'ZhhAndYzm',
    VUE_APP_YJCZ: protocolStr + '//{{ LOCAL_SERVER_ADDRESS }}:13012/plugging',
    VUE_APP_WEBTERMINAL: protocolStr + '//{{ LOCAL_SERVER_ADDRESS }}:8888/',
    // 密码是否以加密方式登录
    VUE_APP_ISENCRYPTION: true
  }
}())