export class LinkCompletionRules {
  // 网盘类链接前缀映射
  static readonly CLOUD_STORAGE_PREFIXES: Map<string, string> = new Map([
    ['pan.baidu.com/s/', 'https://pan.baidu.com/s/'],
    ['pan.baidu.com/share/', 'https://pan.baidu.com/share/'],
    ['baidu.com/s/', 'https://pan.baidu.com/s/'],
    ['baidupan.com/s/', 'https://pan.baidu.com/s/'],

    ['alipan.com/s/', 'https://www.alipan.com/s/'],
    ['aliyundrive.com/s/', 'https://www.alipan.com/s/'],
    ['alywp.net/', 'https://alywp.net/'],

    ['pan.quark.cn/s/', 'https://pan.quark.cn/s/'],
    ['quark.cn/s/', 'https://pan.quark.cn/s/'],

    ['lanzou', 'https://www.lanzouj.com/'],
    ['lanzous.com/', 'https://www.lanzous.com/'],
    ['lanzouw.com/', 'https://www.lanzouw.com/'],
    ['lanzoui.com/', 'https://www.lanzoui.com/'],
    ['lanzouj.com/', 'https://www.lanzouj.com/'],
    ['lanzn.com/', 'https://www.lanzouj.com/'],

    ['pan.xunlei.com/s/', 'https://pan.xunlei.com/s/'],
    ['xunlei.com/s/', 'https://pan.xunlei.com/s/'],

    ['115.com/s/', 'https://115.com/s/'],
    ['115.com/l/', 'https://115.com/l/'],

    ['123pan.com/s/', 'https://www.123pan.com/s/'],
    ['123865.com/s/', 'https://www.123pan.com/s/'],

    ['cloud.189.cn/t/', 'https://cloud.189.cn/t/'],
    ['189.cn/t/', 'https://cloud.189.cn/t/'],

    ['share.weiyun.com/', 'https://share.weiyun.com/'],
    ['weiyun.com/', 'https://share.weiyun.com/'],

    ['yun.139.com/', 'https://yun.139.com/'],

    ['mega.nz/file/', 'https://mega.nz/file/'],
    ['mega.nz/folder/', 'https://mega.nz/folder/'],

    ['jianguoyun.com/p/', 'https://www.jianguoyun.com/p/'],

    ['pan.wo.cn/s/', 'https://pan.wo.cn/s/'],

    ['cowtransfer.com/s/', 'https://cowtransfer.com/s/'],
    ['wenshushu.cn/f/', 'https://www.wenshushu.cn/f/'],
  ]);

  // 视频平台链接前缀映射
  static readonly VIDEO_PLATFORM_PREFIXES: Map<string, string> = new Map([
    ['bilibili.com/video/', 'https://www.bilibili.com/video/'],
    ['bili2233.cn/', 'https://www.bilibili.com/video/'],
    ['b23.tv/', 'https://www.bilibili.com/video/'],

    ['youtube.com/watch?v=', 'https://www.youtube.com/watch?v='],
    ['youtu.be/', 'https://www.youtube.com/watch?v='],
    ['youtube.com/shorts/', 'https://www.youtube.com/shorts/'],

    ['douyin.com/video/', 'https://www.douyin.com/video/'],
    ['iesdouyin.com/share/video/', 'https://www.douyin.com/video/'],
    ['v.douyin.com/', 'https://www.douyin.com/video/'],

    ['tiktok.com/@', 'https://www.tiktok.com/@'],
    ['vm.tiktok.com/', 'https://www.tiktok.com/@'],

    ['ixigua.com/', 'https://www.ixigua.com/'],
    ['toutiao.com/', 'https://www.toutiao.com/'],

    ['kuaishou.com/short-video/', 'https://www.kuaishou.com/short-video/'],
    ['chenzhongtech.com/', 'https://www.kuaishou.com/short-video/'],
  ]);

  // 社交/图片平台链接前缀映射
  static readonly SOCIAL_PLATFORM_PREFIXES: Map<string, string> = new Map([
    ['weibo.com/', 'https://weibo.com/'],
    ['m.weibo.cn/status/', 'https://m.weibo.cn/status/'],

    ['x.com/', 'https://x.com/'],
    ['twitter.com/', 'https://twitter.com/'],
    ['t.co/', 'https://t.co/'],

    ['zhihu.com/question/', 'https://www.zhihu.com/question/'],
    ['zhihu.com/people/', 'https://www.zhihu.com/people/'],

    ['pixiv.net/artworks/', 'https://www.pixiv.net/artworks/'],
    ['pixiv.net/users/', 'https://www.pixiv.net/users/'],
    ['pximg.net/', 'https://www.pixiv.net/artworks/'],

    ['lofter.com/post/', 'https://www.lofter.com/post/'],

    ['github.com/', 'https://github.com/'],
    ['gist.github.com/', 'https://gist.github.com/'],
  ]);

  // B站BV号转完整链接
  static completeBilibiliLink(input: string): string {
    const bvPattern = /BV[a-zA-Z0-9]{10}/;
    const match = input.match(bvPattern);
    if (match) {
      return `https://www.bilibili.com/video/${match[0]}`;
    }

    const avPattern = /av(\d+)/;
    const avMatch = input.match(avPattern);
    if (avMatch) {
      return `https://www.bilibili.com/video/av${avMatch[1]}`;
    }

    return input;
  }

  // Pixiv PID转完整链接
  static completePixivLink(input: string): string {
    const pidPattern = /(\d{6,})/;
    const match = input.match(pidPattern);
    if (match && !input.includes('pixiv.net')) {
      return `https://www.pixiv.net/artworks/${match[1]}`;
    }
    return input;
  }

  // 通用链接补全
  static completeLink(input: string): string {
    let result = input.trim();

    // 尝试匹配已知的平台前缀
    for (const entry of LinkCompletionRules.CLOUD_STORAGE_PREFIXES) {
      const key = entry[0];
      const prefix = entry[1];
      if (result.includes(key) && !result.startsWith('http')) {
        const index = result.indexOf(key);
        const suffix = result.substring(index + key.length);
        return `${prefix}${suffix}`;
      }
    }

    for (const entry of LinkCompletionRules.VIDEO_PLATFORM_PREFIXES) {
      const key = entry[0];
      const prefix = entry[1];
      if (result.includes(key) && !result.startsWith('http')) {
        const index = result.indexOf(key);
        const suffix = result.substring(index + key.length);
        return `${prefix}${suffix}`;
      }
    }

    // 特殊平台处理
    if (result.includes('bilibili') || result.includes('BV') || result.includes('av')) {
      return LinkCompletionRules.completeBilibiliLink(result);
    }

    if (result.includes('pixiv') || (/^\d{6,}$/.test(result))) {
      return LinkCompletionRules.completePixivLink(result);
    }

    // 如果没有协议头,添加 https://
    if (!result.startsWith('http://') && !result.startsWith('https://')) {
      // 检查是否是域名格式
      if (result.includes('.') && !result.includes(' ')) {
        result = `https://${result}`;
      }
    }

    return result;
  }
}
