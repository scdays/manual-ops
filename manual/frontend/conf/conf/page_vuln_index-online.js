(function () {
  let protocolStr = document.location.protocol
  let socketWs = 'ws:'
  if (protocolStr === 'https:') {
    socketWs = 'wss:'
  } else {
    protocolStr = 'http:'
  }
  const host = document.location.host
  const url = protocolStr + '//' + host
  const ip = host.split(":")[0]
  const socketUrl = socketWs + '//' + ip
  window['conf'] = {
    VUE_APP_PREVIEW: false,
    VUE_APP_SYSTEM_URL: url + '/system',
    VUE_APP_COMPONENTS_URL: url + '/components',
    VUE_APP_API_BASIC_URL: url + '/basic',
    VUE_APP_API_VULNERABILITY_URL: url + '/vulnerability',
    VUE_APP_API_INFOASSETS_URL: url + '/infoAssets',
    VUE_APP_API_NETWORKMAPPING_URL: url + '/networkMapping',
    VUE_APP_API_THREATINTELLIGENCE_URL: url + '/threatIntelligence',
    VUE_APP_API_RISKWARNING_URL: url + '/riskWarning',
    VUE_APP_API_MAINTAIN_URL: url + '/maintain',
    VUE_APP_API_PORTRAITRETRIEVAL_URL: url + '/portraitretrieval',
    VUE_APP_API_OTHER_URL: url + '/other',
    VUE_APP_API_COLLECT_URL: url + '/collect',
    VUE_APP_API_PEAR_URL: url + '/pearFront',
    VUE_APP_API_LEAK_URL: url + '/leak',
    VUE_APP_API_ONECLICK_URL: url + '/oneClick',
    VUE_APP_API_MAIL_URL: url + '/mail',
    VUE_APP_API_CHART_URL: url + '/chart',
    VUE_APP_API_GM16_URL: url + '/topology',
    VUE_APP_API_ASSETLEAK_URL: url + '/assetLeak',
    VUE_APP_API_TAXUS_URL: url + '/taxus',
    VUE_APP_API_ASSETREPORT_URL: url + '/assetReport',
    VUE_APP_API_NEWLEAK_URL: url + '/safeLeak',

    VUE_APP_PROVINCE: '{{APP_PROVINCE}}',
    VUE_APP_TITLE: '{{ APP_TITLE }}',
    VUE_APP_PLATFORM: 'dongfangtong',
    VUE_APP_SOCKETURL: socketUrl,
    VUE_APP_LOGINMODE: 'Zhh',
    // 密码是否以加密方式登录
    VUE_APP_ISENCRYPTION: false,
    // 线上版本去掉 404 500 等报错提示
    VUE_APP_ONLINE: true,
    // 联系方式
    VUE_APP_Tel: ''
  }
}())