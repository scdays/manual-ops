#!/bin/bash
# 从 Nacos 拉取配置到本地目录（与 03.publish.sh 互为逆操作）
ARGS_HI=$*
SCRIPT_AB_PATH=$(readlink -f $0)
BIN=${SCRIPT_AB_PATH%/*}
. $BIN/../public.sh
. $BIN/../variables/nacos.conf
. $BIN/../variables/component.conf

DIR=$NACOS_CONFIG_DIR
PAGE_SIZE=100
PULL_ALL_GROUPS=0

fun_print_usage() {
  printf " \033[33mUSAGE OPTION: $0 [-i] [-d directory] [-e group] [-h host] [-n namespace] [-p port] [-a all groups]\033[0m\n"
  printf " \033[33m  -d  输出目录，默认 %s\033[0m\n" "$NACOS_CONFIG_DIR"
  printf " \033[33m  -e  配置分组，默认 %s\033[0m\n" "$NACOS_ENV"
  printf " \033[33m  -a  拉取命名空间下全部分组\033[0m\n"
}

arg_shift() {
  while getopts ":ad:e:h:n:p:v:" opt; do
    case $opt in
    a) PULL_ALL_GROUPS=1 ;;
    d) DIR=$OPTARG ;;
    e) NACOS_ENV=$OPTARG ;;
    h) NACOS_HOST=$OPTARG ;;
    n) NACOS_NAMESPACE=$OPTARG ;;
    p) NACOS_PORT=$OPTARG ;;
    v) VERSION=$OPTARG ;;
    ?)
      if [ ! "$OPTARG" = 'i' ]; then
        printf "\033[31m%-16s%s\033[0m\n" "无效的选项" "-$OPTARG"
        exit 2
      fi
      ;;
    esac
  done
}

fun_print_var() {
  print_default_minus
  printf "\033[33m%-20s%s\033[0m\n" VERSION "${VERSION:-}"
  printf "\033[33m%-20s%s\033[0m\n" DIR "$DIR"
  printf "\033[33m%-20s%s\033[0m\n" NACOS_HOST "$NACOS_HOST"
  printf "\033[33m%-20s%s\033[0m\n" NACOS_PORT "$NACOS_PORT"
  printf "\033[33m%-20s%s\033[0m\n" NACOS_NAMESPACE "$NACOS_NAMESPACE"
  if [ "$PULL_ALL_GROUPS" -eq 1 ]; then
    printf "\033[33m%-20s%s\033[0m\n" GROUP "(all)"
  else
    printf "\033[33m%-20s%s\033[0m\n" GROUP "$NACOS_ENV"
  fi
}

function init() {
  arg_shift $*
  fun_print_var
}

function setup() {
  init
  mkdir -p "$DIR"
  print_default_minus

  export NACOS_HOST NACOS_PORT NACOS_NAMESPACE NACOS_USERNAME NACOS_PASSWORD
  export NACOS_ENV DIR PAGE_SIZE PULL_ALL_GROUPS

  python - <<'PY'
# -*- coding: utf-8 -*-
from __future__ import print_function
import json
import os
import re
import sys

try:
    import urllib2
    import urllib
except ImportError:
    import urllib.request as urllib2
    import urllib.parse as urllib

try:
    unicode
except NameError:
    unicode = str

HOST = os.environ.get('NACOS_HOST', '127.0.0.1')
PORT = os.environ.get('NACOS_PORT', '8848')
NAMESPACE = os.environ.get('NACOS_NAMESPACE', '')
USERNAME = os.environ.get('NACOS_USERNAME', 'nacos')
PASSWORD = os.environ.get('NACOS_PASSWORD', 'nacos')
GROUP = os.environ.get('NACOS_ENV', 'PRODUCT')
OUT_DIR = os.environ.get('DIR', '/opt/storage/nacos/config')
PAGE_SIZE = int(os.environ.get('PAGE_SIZE', '100'))
ALL_GROUPS = os.environ.get('PULL_ALL_GROUPS', '0') == '1'

TYPE_EXT = {
    'yaml': 'yml', 'yml': 'yml', 'properties': 'properties',
    'json': 'json', 'xml': 'xml', 'text': 'txt',
}


def http_request(url, data=None, method=None):
    if data is not None and not isinstance(data, bytes):
        data = data.encode('utf-8')
    req = urllib2.Request(url, data=data)
    if method:
        req.get_method = lambda: method
    try:
        resp = urllib2.urlopen(req, timeout=60)
        body = resp.read()
        if isinstance(body, bytes):
            body = body.decode('utf-8', 'replace')
        return body
    except Exception as exc:
        print('ERROR\t%s' % exc)
        return ''


def login():
    body = 'username=%s&password=%s' % (urllib.quote(USERNAME), urllib.quote(PASSWORD))
    for path in ('/nacos/v1/auth/login', '/nacos/v1/auth/users/login'):
        url = 'http://%s:%s%s' % (HOST, PORT, path)
        try:
            raw = http_request(url, body, 'POST')
            data = json.loads(raw or '{}')
            token = data.get('accessToken') or ''
            if token:
                return token
        except Exception:
            pass
    return ''


def safe_name(name):
    return re.sub(r'[^a-zA-Z0-9._-]', '_', name or '')


def ext_for(data_id, cfg_type):
    if data_id and '.' in data_id.split('/')[-1]:
        return ''
    return TYPE_EXT.get((cfg_type or 'yaml').lower(), 'yml')


def fetch_list(token, group, page_no):
    q = urllib.urlencode({
        'search': 'blur', 'dataId': '', 'group': group,
        'pageNo': str(page_no), 'pageSize': str(PAGE_SIZE),
        'tenant': NAMESPACE,
    })
    url = 'http://%s:%s/nacos/v1/cs/configs?%s' % (HOST, PORT, q)
    if token:
        url += '&accessToken=' + urllib.quote(token)
    raw = http_request(url)
    if not raw:
        return None
    try:
        return json.loads(raw)
    except Exception:
        print('ERROR\tinvalid list json: %s' % raw[:200])
        return None


def fetch_content(token, data_id, group):
    q = urllib.urlencode({
        'show': 'all', 'dataId': data_id, 'group': group, 'tenant': NAMESPACE,
    })
    url = 'http://%s:%s/nacos/v1/cs/configs?%s' % (HOST, PORT, q)
    if token:
        url += '&accessToken=' + urllib.quote(token)
    return http_request(url)


def save_item(data_id, group, cfg_type, content):
    ext = ext_for(data_id, cfg_type)
    if ext:
        fname = safe_name('%s.%s' % (data_id, ext))
    else:
        fname = safe_name(data_id)
    if ALL_GROUPS:
        out_dir = os.path.join(OUT_DIR, safe_name(group))
    else:
        out_dir = OUT_DIR
    if not os.path.isdir(out_dir):
        os.makedirs(out_dir)
    path = os.path.join(out_dir, fname)
    with open(path, 'w') as fh:
        if content is None:
            content = ''
        if isinstance(content, unicode):
            fh.write(content.encode('utf-8'))
        else:
            fh.write(content)
    if ALL_GROUPS:
        print('PULL\t[%s]\t%s' % (group, path))
    else:
        print('PULL\t%s' % path)
    return path


def main():
    token = login()
    if not token:
        print('WARN\tno accessToken, try anonymous pull')

    group_filter = '' if ALL_GROUPS else GROUP
    page_no = 1
    pages = 1
    ok = 0
    fail = 0

    while page_no <= pages:
        data = fetch_list(token, group_filter, page_no)
        if data is None:
            fail += 1
            break
        pages = int(data.get('pagesAvailable') or 1)
        total = int(data.get('totalCount') or 0)
        if page_no == 1:
            print('TOTAL\t%d' % total)
        items = data.get('pageItems') or []
        if not items and total == 0:
            print('WARN\tno configs in namespace=%s group=%s' % (NAMESPACE, group_filter or '(all)'))
            break
        for item in items:
            data_id = item.get('dataId') or ''
            group = item.get('group') or GROUP
            cfg_type = item.get('type') or 'yaml'
            content = item.get('content')
            if content is None:
                content = fetch_content(token, data_id, group)
            if content is None:
                print('FAIL\t%s\t%s' % (group, data_id))
                fail += 1
                continue
            try:
                save_item(data_id, group, cfg_type, content)
                ok += 1
            except Exception as exc:
                print('FAIL\t%s\t%s\t%s' % (group, data_id, exc))
                fail += 1
        page_no += 1

    print('SUMMARY\tSUCCESS=%d\tFAILURE=%d\tDIR=%s' % (ok, fail, OUT_DIR))
    sys.exit(1 if fail and not ok else 0)

if __name__ == '__main__':
    main()
PY

  py_ret=$?
  print_default_minus
  if [ "$py_ret" -ne 0 ]; then
    printf "\033[31m%s\033[0m\n" "拉取未完成，请检查 Nacos 地址、命名空间、分组及账号密码"
    exit 1
  fi
}

fun_run $*
