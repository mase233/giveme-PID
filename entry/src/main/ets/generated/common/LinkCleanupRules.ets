interface CleanResult {
  cleaned: string;
  removed: string[];
}

export class LinkCleanupRules {
  // 常见中文替换词映射
  static readonly CHINESE_REPLACEMENTS: Map<string, string> = new Map([
    ['点', '.'],
    ['丶', '.'],
    ['·', '.'],
    ['。', '.'],
    ['斜杠', '/'],
    ['丨', '/'],
    ['竖线', '/'],
    ['冒号', ':'],
    ['问号', '?'],
    ['等于', '='],
    ['和', '&'],
    ['井号', '#'],
    ['百分号', '%'],
  ]);

  // 需要移除的emoji范围(基本emoji区)
  static readonly EMOJI_RANGES: number[][] = [
    [0x1F600, 0x1F64F], // Emoticons
    [0x1F300, 0x1F5FF], // Misc Symbols and Pictographs
    [0x1F680, 0x1F6FF], // Transport and Map
    [0x1F1E0, 0x1F1FF], // Regional indicators
    [0x2600, 0x26FF],   // Misc symbols
    [0x2700, 0x27BF],   // Dingbats
    [0xFE00, 0xFE0F],   // Variation Selectors
    [0x1F900, 0x1F9FF], // Supplemental Symbols
    [0x1FA00, 0x1FA6F], // Chess Symbols
    [0x1FA70, 0x1FAFF], // Symbols and Pictographs Extended-A
  ];

  // 零宽度字符
  static readonly ZERO_WIDTH_CHARS: string[] = [
    '\u200B', // Zero Width Space
    '\u200C', // Zero Width Non-Joiner
    '\u200D', // Zero Width Joiner
    '\uFEFF', // Zero Width No-Break Space
    '\u2060', // Word Joiner
    '\u2061', // Function Application
    '\u2062', // Invisible Times
    '\u2063', // Invisible Separator
  ];

  // 常见干扰文字模式
  static readonly INTERFERENCE_PATTERNS: RegExp[] = [
    /删/g,
    /除/g,
    /厨/g,
    /次/g,
    /闷/g,
    /请/g,
    /微/g,
    /信/g,
    /加/g,
    /Q/g,
    /群/g,
    /扣/g,
    /球/g,
    /裙/g,
    /看/g,
    /主/g,
    /页/g,
    /公/g,
    /众/g,
    /号/g,
  ];

  // 检查字符是否为emoji
  static isEmoji(char: string): boolean {
    const code = char.codePointAt(0);
    if (!code) return false;

    for (const range of LinkCleanupRules.EMOJI_RANGES) {
      if (code >= range[0] && code <= range[1]) {
        return true;
      }
    }
    return false;
  }

  // 检查是否为零宽度字符
  static isZeroWidthChar(char: string): boolean {
    return LinkCleanupRules.ZERO_WIDTH_CHARS.includes(char);
  }

  // 移除所有emoji
  static removeEmojis(text: string): string {
    return text.split('').filter(char => !LinkCleanupRules.isEmoji(char)).join('');
  }

  // 移除所有零宽度字符
  static removeZeroWidthChars(text: string): string {
    for (const zwChar of LinkCleanupRules.ZERO_WIDTH_CHARS) {
      text = text.replace(new RegExp(zwChar, 'g'), '');
    }
    return text;
  }

  // 替换中文分隔符为英文
  static replaceChineseSeparators(text: string): string {
    let result = text;
    for (const entry of LinkCleanupRules.CHINESE_REPLACEMENTS) {
      const chinese = entry[0];
      const english = entry[1];
      result = result.replace(new RegExp(chinese, 'g'), english);
    }
    return result;
  }

  // 移除常见干扰文字
  static removeInterferenceText(text: string): string {
    let result = text;
    for (const pattern of LinkCleanupRules.INTERFERENCE_PATTERNS) {
      result = result.replace(pattern, '');
    }
    return result;
  }

  // 提取可能的URL片段
  static extractUrlFragments(text: string): string[] {
    const urlPattern = /[a-zA-Z0-9][-a-zA-Z0-9]*\.[a-zA-Z]{2,}[-a-zA-Z0-9@:%_\+.~#?&//=]*/g;
    const matches = text.match(urlPattern);
    return matches ? matches : [];
  }

  // 主清理函数
  static cleanLink(input: string): string {
    let result = input;

    // 1. 移除零宽度字符
    result = LinkCleanupRules.removeZeroWidthChars(result);

    // 2. 移除emoji
    result = LinkCleanupRules.removeEmojis(result);

    // 3. 替换中文分隔符
    result = LinkCleanupRules.replaceChineseSeparators(result);

    // 4. 移除干扰文字
    result = LinkCleanupRules.removeInterferenceText(result);

    // 5. 清理多余空格
    result = result.replace(/\s+/g, '');

    // 6. 修复协议头
    result = result.replace(/h\s*t\s*t\s*p\s*s?\s*:/gi, 'https:');
    result = result.replace(/h\s*t\s*t\s*p\s*:/gi, 'http:');

    // 7. 确保以http开头
    if (!result.startsWith('http://') && !result.startsWith('https://')) {
      const httpIndex = result.toLowerCase().indexOf('http');
      if (httpIndex > 0) {
        result = result.substring(httpIndex);
      }
      if (!result.startsWith('http')) {
        result = `https://${result}`;
      }
    }

    // 8. 清理末尾多余字符
    result = result.replace(/[^\w\-._~:/?#\[\]@!$&'()*+,;=%]+$/, '');

    return result;
  }

  // 智能识别并清理
  static smartClean(input: string): CleanResult {
    const removed: string[] = [];
    let result = input;

    // 记录被移除的内容
    const beforeLength = result.length;

    // 执行清理
    result = LinkCleanupRules.cleanLink(result);

    const afterLength = result.length;
    if (beforeLength > afterLength) {
      removed.push(`已清理 ${beforeLength - afterLength} 个干扰字符`);
    }

    return {
      cleaned: result,
      removed: removed
    };
  }
}
