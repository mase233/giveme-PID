/*
* Copyright (c) 2024 Huawei Device Co., Ltd.
* Licensed under the Apache License, Version 2.0 (the "License");
* you may not use this file except in compliance with the License.
* You may obtain a copy of the License at
*
*     http://www.apache.org/licenses/LICENSE-2.0
*
* Unless required by applicable law or agreed to in writing, software
* distributed under the License is distributed on an "AS IS" BASIS,
* WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
* See the License for the specific language governing permissions and
* limitations under the License.
*/
import { LinkCleanupRules } from '../common/LinkCleanupRules';
import { CommonConstants } from '../common/CommonConstants';

interface RuleItem {
  title: string;
  icon: string;
  description: string;
  examples: string[];
  rules: string[];
}

@Component
export struct PracticalCleanRulesModule {
  @State currentTabIndex: number = 0;

  private rules: RuleItem[] = [
    {
      title: '表情符号清理',
      icon: '😊',
      description: '移除链接中的所有表情符号',
      examples: [
        'https://example.com/path😊?param=value😂 → https://example.com/path?param=value',
        'http删s://pan.baidu.com/s/1xx → https://pan.baidu.com/s/1xx'
      ],
      rules: LinkCleanupRules.EMOJI_RANGES.map(range => `U+${range[0].toString(16)}-U+${range[1].toString(16)}`)
    },
    {
      title: '零宽度字符清理',
      icon: '⠀',
      description: '移除不可见的零宽度字符',
      examples: [
        'https://example.com/pathparam → https://example.com/pathparam',
        '包含零宽空格的链接会被清理'
      ],
      rules: LinkCleanupRules.ZERO_WIDTH_CHARS.map(char => `U+${char.charCodeAt(0).toString(16)}`)
    },
    {
      title: '中文分隔符替换',
      icon: '。',
      description: '将中文分隔符替换为英文标点',
      examples: [
        'pan.baidu点com/s/xxxx → pan.baidu.com/s/xxxx',
        'https://example点com/path → https://example.com/path'
      ],
      rules: Array.from(LinkCleanupRules.CHINESE_REPLACEMENTS.entries()).map(entry => 
        `${entry[0]} → ${entry[1]}`
      )
    },
    {
      title: '干扰文字移除',
      icon: '删',
      description: '移除常见干扰文字和广告字符',
      examples: [
        'http删s://pan.b厨aidu.co次m/s/1xx → https://pan.baidu.com/s/1xx',
        '链接中的"删"、"厨"、"次"等字会被移除'
      ],
      rules: LinkCleanupRules.INTERFERENCE_PATTERNS.map(pattern => 
        pattern.source.replace(/[\\/g]/g, '')
      )
    }
  ];

  @Builder
  TabBuilder(index: number, title: string, icon: string) {
    Button() {
      Column() {
        Text(icon)
          .fontSize(18)
          .margin({ bottom: 4 })
        Text(title)
          .fontSize(10)
          .fontColor(this.currentTabIndex === index ? $r('app.color.font_primary') : $r('app.color.font_secondary'))
          .fontWeight(this.currentTabIndex === index ? FontWeight.Bold : FontWeight.Medium)
          .textAlign(TextAlign.Center)
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
      }
      .width(60)
      .height(60)
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
    }
    .backgroundColor(this.currentTabIndex === index ? 
      $r('app.color.comp_background_secondary') : 
      $r('app.color.comp_background_primary'))
    .borderRadius($r('sys.float.corner_radius_level6'))
    .padding(8)
  }

  build() {
    Column() {
      Text('清理规则说明')
        .fontSize($r('app.integer.subtitle_text_L'))
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.font_primary'))
        .margin({ bottom: 16 })
        .width('100%')
        .textAlign(TextAlign.Start)

      // 标签页导航
      Scroll() {
        Row({ space: 12 }) {
          ForEach(this.rules, (rule: RuleItem, index: number) => {
            Button() {
              this.TabBuilder(index, rule.title, rule.icon)
            }
            .backgroundColor('')
            .borderRadius($r('sys.float.corner_radius_level6'))
            .onClick(() => {
              this.currentTabIndex = index;
            })
          })
        }
        .padding({ left: 8, right: 8 })
      }
      .scrollable(ScrollDirection.Horizontal)
      .scrollBar(BarState.Off)
      .width('100%')
      .height(80)
      .margin({ bottom: 16 })

      // 当前选中的规则详情
      Column() {
        if (this.rules.length > 0) {
          ForEach([this.rules[this.currentTabIndex]], (rule: RuleItem) => {
          Column() {
            // 规则描述
            Row() {
              Text(rule.icon)
                .fontSize(24)
                .margin({ right: 12 })
              Column() {
                Text(rule.title)
                  .fontSize($r('app.integer.subtitle_text_M'))
                  .fontWeight(FontWeight.Bold)
                  .fontColor($r('app.color.font_primary'))
                  .margin({ bottom: 4 })
                Text(rule.description)
                  .fontSize(12)
                  .fontColor($r('app.color.font_secondary'))
                  .maxLines(2)
                  .textOverflow({ overflow: TextOverflow.Ellipsis })
              }
              .layoutWeight(1)
              .alignItems(HorizontalAlign.Start)
            }
            .width('100%')
            .margin({ bottom: 16 })

            // 示例展示
            Column() {
              Text('处理示例')
                .fontSize(12)
                .fontWeight(FontWeight.Medium)
                .fontColor($r('app.color.font_secondary'))
                .margin({ bottom: 8 })
                .width('100%')
                .textAlign(TextAlign.Start)

              ForEach(rule.examples, (example: string, index: number) => {
                Text(example)
                  .fontSize(10)
                  .fontColor($r('app.color.font_tertiary'))
                  .backgroundColor($r('app.color.comp_background_primary'))
                  .borderRadius($r('sys.float.corner_radius_level4'))
                  .padding(8)
                  .margin({ bottom: 6 })
                  .width('100%')
                  .textOverflow({ overflow: TextOverflow.Ellipsis })
                  .maxLines(2)
              })
            }
            .width('100%')
            .margin({ bottom: 16 })

            // 规则列表
            Column() {
              Text('支持的规则')
                .fontSize(12)
                .fontWeight(FontWeight.Medium)
                .fontColor($r('app.color.font_secondary'))
                .margin({ bottom: 8 })
                .width('100%')
                .textAlign(TextAlign.Start)

              Column({ space: 4 }) {
                ForEach(rule.rules, (ruleItem: string, index: number) => {
                  Row() {
                    Text('•')
                      .fontSize(10)
                      .fontColor($r('app.color.font_tertiary'))
                      .margin({ right: 6 })
                    Text(ruleItem)
                      .fontSize(10)
                      .fontColor($r('app.color.font_tertiary'))
                      .layoutWeight(1)
                      .textOverflow({ overflow: TextOverflow.Ellipsis })
                      .maxLines(1)
                  }
                  .width('100%')
                })
              }
              .width('100%')
              .padding(8)
              .backgroundColor($r('app.color.comp_background_primary'))
              .borderRadius($r('sys.float.corner_radius_level6'))
            }
            .width('100%')
          }
          .width('100%')
          .padding(16)
          .backgroundColor($r('app.color.comp_background_secondary'))
          .borderRadius($r('sys.float.corner_radius_level8'))
          })
        }
      }
      .width('100%')
    }
    .width('92%')
    .padding(16)
    .backgroundColor($r('app.color.comp_background_primary'))
    .borderRadius($r('sys.float.corner_radius_level8'))
    .margin({ bottom: 16 })
  }
}
