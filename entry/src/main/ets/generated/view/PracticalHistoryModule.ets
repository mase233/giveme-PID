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
import { promptAction } from '@kit.ArkUI';
import pasteboard from '@ohos.pasteboard';
import { CommonConstants } from '../common/CommonConstants';

interface HistoryItem {
  id: number;
  original: string;
  processed: string;
  timestamp: string;
  type: 'completion' | 'cleanup';
}

@Component
export struct PracticalHistoryModule {
  @State historyItems: HistoryItem[] = [
    {
      id: 1,
      original: 'BV1GJ41187',
      processed: 'https://www.bilibili.com/video/BV1GJ41187',
      timestamp: '2024-01-15 14:30',
      type: 'completion'
    },
    {
      id: 2,
      original: 'http删s://pan.b厨aidu.co次m/s/1xx',
      processed: 'https://pan.baidu.com/s/1xx',
      timestamp: '2024-01-15 14:25',
      type: 'cleanup'
    },
    {
      id: 3,
      original: '12345678',
      processed: 'https://www.pixiv.net/artworks/12345678',
      timestamp: '2024-01-15 14:20',
      type: 'completion'
    },
    {
      id: 4,
      original: 'https://example.com/😊path?param=value😂',
      processed: 'https://example.com/path?param=value',
      timestamp: '2024-01-15 14:15',
      type: 'cleanup'
    }
  ];

  // 复制处理结果
  private copyResult(text: string): void {
    try {
      const systemPasteboard = pasteboard.getSystemPasteboard();
      const pasteboardData = pasteboard.createData(pasteboard.MIMETYPE_TEXT_PLAIN, text);
      systemPasteboard.setData(pasteboardData);
      
      promptAction.showToast({
        message: '已复制到粘贴板',
        duration: 1500
      });
    } catch (error) {
      promptAction.showToast({
        message: '复制失败',
        duration: 2000
      });
    }
  }

  // 清空历史记录
  private clearHistory(): void {
    this.historyItems = [];
    promptAction.showToast({
      message: '历史记录已清空',
      duration: 1500
    });
  }

  // 获取类型图标
  private getTypeIcon(type: string): string {
    return type === 'completion' ? '🔗' : '🧹';
  }

  // 获取类型颜色
  private getTypeColor(type: string): Resource {
    return type === 'completion' ? 
      $r('app.color.font_emphasize') : 
      $r('app.color.font_primary');
  }

  build() {
    Column() {
      Row() {
        Text('处理历史')
          .fontSize($r('app.integer.subtitle_text_L'))
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.font_primary'))
          .layoutWeight(1)

        if (this.historyItems.length > 0) {
          Button('清空历史')
            .height(28)
            .fontSize(10)
            .backgroundColor($r('app.color.comp_background_secondary'))
            .borderRadius($r('sys.float.corner_radius_level4'))
            .onClick(() => this.clearHistory())
        }
      }
      .width('100%')
      .margin({ bottom: 16 })

      if (this.historyItems.length === 0) {
        Column() {
          Text('暂无历史记录')
            .fontSize(14)
            .fontColor($r('app.color.font_secondary'))
            .margin({ bottom: 8 })
          Text('处理后的链接将显示在这里')
            .fontSize(12)
            .fontColor($r('app.color.font_tertiary'))
        }
        .width('100%')
        .height(120)
        .justifyContent(FlexAlign.Center)
        .alignItems(HorizontalAlign.Center)
        .backgroundColor($r('app.color.comp_background_secondary'))
        .borderRadius($r('sys.float.corner_radius_level8'))
      } else {
        List({ space: 12 }) {
          ForEach(this.historyItems, (item: HistoryItem) => {
            ListItem() {
              Column() {
                // 头部信息
                Row() {
                  Text(this.getTypeIcon(item.type))
                    .fontSize(16)
                    .margin({ right: 8 })
                  Column() {
                    Text(item.type === 'completion' ? '链接补全' : '链接清理')
                      .fontSize(12)
                      .fontWeight(FontWeight.Medium)
                      .fontColor(this.getTypeColor(item.type))
                    Text(item.timestamp)
                      .fontSize(10)
                      .fontColor($r('app.color.font_tertiary'))
                  }
                  .layoutWeight(1)
                  .alignItems(HorizontalAlign.Start)
                }
                .width('100%')
                .margin({ bottom: 12 })

                // 原始链接
                Column() {
                  Text('原始链接')
                    .fontSize(10)
                    .fontColor($r('app.color.font_secondary'))
                    .margin({ bottom: 4 })
                    .width('100%')
                    .textAlign(TextAlign.Start)
                  Text(item.original)
                    .fontSize(10)
                    .fontColor($r('app.color.font_tertiary'))
                    .backgroundColor($r('app.color.comp_background_primary'))
                    .borderRadius($r('sys.float.corner_radius_level4'))
                    .padding(8)
                    .width('100%')
                    .textOverflow({ overflow: TextOverflow.Ellipsis })
                    .maxLines(1)
                }
                .width('100%')
                .margin({ bottom: 8 })

                // 处理后链接
                Column() {
                  Text('处理后链接')
                    .fontSize(10)
                    .fontColor($r('app.color.font_secondary'))
                    .margin({ bottom: 4 })
                    .width('100%')
                    .textAlign(TextAlign.Start)
                  Text(item.processed)
                    .fontSize(10)
                    .fontColor($r('app.color.font_tertiary'))
                    .backgroundColor($r('app.color.comp_background_primary'))
                    .borderRadius($r('sys.float.corner_radius_level4'))
                    .padding(8)
                    .width('100%')
                    .textOverflow({ overflow: TextOverflow.Ellipsis })
                    .maxLines(1)
                }
                .width('100%')
                .margin({ bottom: 12 })

                // 操作按钮
                Row() {
                  Button('复制原始')
                    .layoutWeight(1)
                    .height(28)
                    .fontSize(10)
                    .backgroundColor($r('app.color.comp_background_secondary'))
                    .borderRadius($r('sys.float.corner_radius_level4'))
                    .onClick(() => this.copyResult(item.original))
                    .margin({ right: 6 })

                  Button('复制结果')
                    .layoutWeight(1)
                    .height(28)
                    .fontSize(10)
                    .backgroundColor($r('app.color.confirm'))
                    .borderRadius($r('sys.float.corner_radius_level4'))
                    .onClick(() => this.copyResult(item.processed))
                    .margin({ left: 6 })
                }
                .width('100%')
              }
              .width('100%')
              .padding(16)
            }
            .width('100%')
            .backgroundColor($r('app.color.comp_background_secondary'))
            .borderRadius($r('sys.float.corner_radius_level8'))
          })
        }
        .width('100%')
        .height(400)
        .divider({ strokeWidth: 1, color: $r('app.color.comp_background_primary') })
      }
    }
    .width('92%')
    .padding(16)
    .backgroundColor($r('app.color.comp_background_primary'))
    .borderRadius($r('sys.float.corner_radius_level8'))
    .margin({ bottom: 16 })
  }
}