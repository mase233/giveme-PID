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
import { LinkProcessService } from '../service/LinkProcessService';
import { promptAction } from '@kit.ArkUI';
import pasteboard from '@ohos.pasteboard';
import { CommonConstants } from '../common/CommonConstants';

interface ExampleItem {
  title: string;
  before: string;
  after: string;
  description: string;
}

@Component
export struct PracticalExamplesModule {
  @State selectedExample: number = 0;

  // 示例数据
  private examples: ExampleItem[] = [
    {
      title: 'B站BV号补全',
      before: 'BV1GJ41187',
      after: 'https://www.bilibili.com/video/BV1GJ41187',
      description: '将B站BV号补全为完整链接'
    },
    {
      title: 'Pixiv PID补全',
      before: '12345678',
      after: 'https://www.pixiv.net/artworks/12345678',
      description: '将Pixiv作品ID补全为完整链接'
    },
    {
      title: '百度网盘清理',
      before: 'http删s://pan.b厨aidu.co次m/s/1x闷x',
      after: 'https://pan.baidu.com/s/1xx',
      description: '移除网盘链接中的干扰字符'
    },
    {
      title: '带表情链接清理',
      before: 'https://www.example.com/😊path?param=value😂',
      after: 'https://www.example.com/path?param=value',
      description: '移除链接中的表情符号'
    },
    {
      title: '中文分隔符替换',
      before: 'pan.baidu点com/s/xxxx',
      after: 'https://pan.baidu.com/s/xxxx',
      description: '将中文分隔符替换为英文'
    },
    {
      title: '零宽度字符清理',
      before: 'https://example.com/pathparam',
      after: 'https://example.com/pathparam',
      description: '移除不可见的零宽度字符'
    }
  ];

  // 复制示例到输入框
  private copyToClipboard(text: string): void {
    try {
      const systemPasteboard = pasteboard.getSystemPasteboard();
      const pasteboardData = pasteboard.createData(pasteboard.MIMETYPE_TEXT_PLAIN, text);
      systemPasteboard.setData(pasteboardData);
      
      promptAction.showToast({
        message: '示例已复制到粘贴板',
        duration: 1500
      });
    } catch (error) {
      promptAction.showToast({
        message: '复制失败',
        duration: 2000
      });
    }
  }

  @Builder
  ExampleBuilder(example: ExampleItem) {
    Column() {
      // 处理前
      Column() {
        Text('处理前')
          .fontSize(12)
          .fontWeight(FontWeight.Medium)
          .fontColor($r('app.color.font_secondary'))
          .margin({ bottom: 6 })
          .width('100%')
          .textAlign(TextAlign.Start)

        Text(example.before)
          .width('100%')
          .fontSize(11)
          .fontColor($r('app.color.font_tertiary'))
          .backgroundColor($r('app.color.comp_background_primary'))
          .borderRadius($r('sys.float.corner_radius_level6'))
          .padding(10)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .maxLines(2)
          .border({ width: 1, color: $r('app.color.comp_background_secondary') })
      }
      .width('100%')
      .margin({ bottom: 12 })

      // 处理后
      Column() {
        Text('处理后')
          .fontSize(12)
          .fontWeight(FontWeight.Medium)
          .fontColor($r('app.color.font_secondary'))
          .margin({ bottom: 6 })
          .width('100%')
          .textAlign(TextAlign.Start)

        Text(example.after)
          .width('100%')
          .fontSize(11)
          .fontColor($r('app.color.font_tertiary'))
          .backgroundColor($r('app.color.comp_background_primary'))
          .borderRadius($r('sys.float.corner_radius_level6'))
          .padding(10)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .maxLines(2)
          .border({ width: 1, color: $r('app.color.comp_background_secondary') })
      }
      .width('100%')
      .margin({ bottom: 12 })

      // 描述
      Text(example.description)
        .fontSize(10)
        .fontColor($r('app.color.font_tertiary'))
        .width('100%')
        .textAlign(TextAlign.Start)
        .margin({ bottom: 12 })

      // 操作按钮
      Row() {
        Button('复制处理前')
          .layoutWeight(1)
          .height(32)
          .fontSize(10)
          .backgroundColor($r('app.color.comp_background_secondary'))
          .borderRadius($r('sys.float.corner_radius_level4'))
          .border({ width: 1, color: $r('app.color.comp_background_secondary') })
          .margin({ right: 8 })
          .onClick(() => this.copyToClipboard(example.before))

        Button('复制处理后')
          .layoutWeight(1)
          .height(32)
          .fontSize(10)
          .backgroundColor($r('app.color.comp_background_secondary'))
          .borderRadius($r('sys.float.corner_radius_level4'))
          .border({ width: 1, color: $r('app.color.comp_background_secondary') })
          .margin({ left: 8 })
          .onClick(() => this.copyToClipboard(example.after))
      }
      .width('100%')
    }
    .width('100%')
    .padding(16)
    .backgroundColor($r('app.color.comp_background_secondary'))
    .borderRadius($r('sys.float.corner_radius_level8'))
  }

  build() {
    Column() {
      Text('链接处理示例')
        .fontSize($r('app.integer.subtitle_text_L'))
        .fontWeight(FontWeight.Bold)
        .fontColor($r('app.color.font_primary'))
        .margin({ bottom: 16 })
        .width('100%')
        .textAlign(TextAlign.Start)

      // 示例选择器
      Row() {
        ForEach(this.examples, (example: ExampleItem, index: number) => {
          Button(example.title)
            .height(32)
            .fontSize(10)
            .backgroundColor(this.selectedExample === index ? 
              $r('app.color.font_emphasize') : 
              $r('app.color.comp_background_secondary'))
            .fontColor(this.selectedExample === index ? 
              $r('app.color.background_primary') : 
              $r('app.color.font_secondary'))
            .borderRadius($r('sys.float.corner_radius_level4'))
            .margin({ right: 8 })
            .onClick(() => {
              this.selectedExample = index;
            })
        })
      }
      .width('100%')
      .margin({ bottom: 16 })

      // 示例展示
      Column() {
        if (this.examples.length > 0) {
          ForEach([this.examples[this.selectedExample]], (example: ExampleItem) => {
            this.ExampleBuilder(example)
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
