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

@Component
export struct HomeProcessorModule {
  @State inputText: string = '';
  @State processedText: string = '';
  @State processingSteps: string[] = [];
  @State isProcessing: boolean = false;

  // 智能处理（一键处理）
  private smartProcess(): void {
    if (!this.inputText.trim()) {
      promptAction.showToast({
        message: '请输入需要处理的链接',
        duration: 2000
      });
      return;
    }

    this.isProcessing = true;
    const result = LinkProcessService.smartProcess(this.inputText);
    this.processedText = result.result;
    this.processingSteps = result.steps;
    this.isProcessing = false;
    
    this.showResultToast();
  }

  // 从粘贴板获取内容
  private async pasteFromClipboard(): Promise<void> {
    try {
      const systemPasteboard = pasteboard.getSystemPasteboard();
      const data = await systemPasteboard.getData();
      if (data && data.hasMimeType(pasteboard.MIMETYPE_TEXT_PLAIN)) {
        this.inputText = data.getPrimaryText();
        promptAction.showToast({
          message: '已从粘贴板获取内容',
          duration: 1500
        });
      } else {
        promptAction.showToast({
          message: '粘贴板为空或内容不可读',
          duration: 2000
        });
      }
    } catch (error) {
      promptAction.showToast({
        message: '粘贴板访问失败',
        duration: 2000
      });
    }
  }

  // 复制处理结果
  private copyResult(): void {
    if (!this.processedText) {
      promptAction.showToast({
        message: '没有可复制的内容',
        duration: 2000
      });
      return;
    }

    try {
      const systemPasteboard = pasteboard.getSystemPasteboard();
      const pasteboardData = pasteboard.createData(pasteboard.MIMETYPE_TEXT_PLAIN, this.processedText);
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

  // 清空输入
  private clearInput(): void {
    this.inputText = '';
    this.processedText = '';
    this.processingSteps = [];
  }

  // 显示处理结果提示
  private showResultToast(): void {
    if (this.inputText === this.processedText) {
      promptAction.showToast({
        message: '链接无需处理',
        duration: 2000
      });
    } else {
      promptAction.showToast({
        message: `智能处理完成，共执行${this.processingSteps.length}步操作`,
        duration: 2500
      });
    }
  }

  build() {
    Column() {
      // 欢迎标题
      Column() {
        Text('链接智能处理工具')
          .fontSize($r('app.integer.title_text_S'))
          .fontWeight(FontWeight.Bold)
          .fontColor($r('app.color.font_primary'))
          .textAlign(TextAlign.Center)
          .margin({ bottom: 4 })

        Text('一键补全和清理各种平台的混淆链接')
          .fontSize($r('app.integer.body_text_S'))
          .fontColor($r('app.color.font_secondary'))
          .textAlign(TextAlign.Center)
          .maxLines(2)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
      }
      .width('100%')
      .padding({ top: 20, bottom: 20 })

      // 输入区域
      TextArea({ text: this.inputText, placeholder: '请粘贴或输入需要处理的链接...' })
        .width('100%')
        .height(120)
        .fontSize(14)
        .padding(12)
        .backgroundColor($r('app.color.comp_background_primary'))
        .borderRadius($r('sys.float.corner_radius_level8'))
        .onChange((value: string) => {
          this.inputText = value;
        })
        .margin({ bottom: 12 })

      // 操作按钮区域
      Row() {
        Button('从粘贴板获取')
          .layoutWeight(1)
          .height(36)
          .fontSize(12)
          .backgroundColor($r('app.color.comp_background_secondary'))
          .borderRadius($r('sys.float.corner_radius_level4'))
          .onClick(() => this.pasteFromClipboard())
          .margin({ right: 8 })

        Button('清空')
          .layoutWeight(1)
          .height(36)
          .fontSize(12)
          .backgroundColor($r('app.color.comp_background_secondary'))
          .borderRadius($r('sys.float.corner_radius_level4'))
          .onClick(() => this.clearInput())
          .margin({ left: 8 })
      }
      .width('100%')
      .margin({ bottom: 16 })

      // 智能处理按钮
      Button('智能处理')
        .width('100%')
        .height(52)
        .fontSize(16)
        .fontWeight(FontWeight.Bold)
        .backgroundColor($r('app.color.confirm'))
        .borderRadius($r('sys.float.corner_radius_level8'))
        .onClick(() => this.smartProcess())
        .margin({ bottom: 20 })

      // 处理结果区域
      if (this.processedText) {
        Column() {
          Text('处理结果')
            .fontSize($r('app.integer.subtitle_text_M'))
            .fontWeight(FontWeight.Medium)
            .fontColor($r('app.color.font_primary'))
            .margin({ bottom: 8 })
            .width('100%')
            .textAlign(TextAlign.Start)

          Text(this.processedText)
            .width('100%')
            .fontSize(12)
            .fontColor($r('app.color.font_secondary'))
            .backgroundColor($r('app.color.comp_background_primary'))
            .borderRadius($r('sys.float.corner_radius_level6'))
            .padding(12)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
            .maxLines(3)
            .margin({ bottom: 12 })

          // 处理步骤
          if (this.processingSteps.length > 0) {
            Text('处理步骤')
              .fontSize(12)
              .fontWeight(FontWeight.Medium)
              .fontColor($r('app.color.font_secondary'))
              .margin({ bottom: 6 })
              .width('100%')
              .textAlign(TextAlign.Start)

            Column() {
              ForEach(this.processingSteps, (step: string, index: number) => {
                Row() {
                  Text(`${index + 1}.`)
                    .fontSize(11)
                    .fontColor($r('app.color.font_tertiary'))
                    .margin({ right: 6 })
                  Text(step)
                    .fontSize(11)
                    .fontColor($r('app.color.font_tertiary'))
                    .layoutWeight(1)
                }
                .width('100%')
                .margin({ bottom: 4 })
              })
            }
            .width('100%')
            .margin({ bottom: 12 })
          }

          Button('复制结果')
            .width('100%')
            .height(40)
            .fontSize(14)
            .fontWeight(FontWeight.Medium)
            .backgroundColor($r('app.color.confirm'))
            .borderRadius($r('sys.float.corner_radius_level6'))
            .onClick(() => this.copyResult())
        }
        .width('100%')
        .padding(16)
        .backgroundColor($r('app.color.comp_background_secondary'))
        .borderRadius($r('sys.float.corner_radius_level8'))
        .margin({ top: 8 })
      }

      // 处理中状态
      if (this.isProcessing) {
        Row() {
          Progress({ value: 0, total: 100, type: ProgressType.Ring })
            .width(20)
            .height(20)
          Text('处理中...')
            .fontSize(12)
            .fontColor($r('app.color.font_secondary'))
            .margin({ left: 8 })
        }
        .width('100%')
        .justifyContent(FlexAlign.Center)
        .margin({ top: 16 })
      }

      // 功能说明
      Column() {
        Text('支持的功能')
          .fontSize($r('app.integer.subtitle_text_M'))
          .fontWeight(FontWeight.Medium)
          .fontColor($r('app.color.font_primary'))
          .margin({ bottom: 12 })
          .width('100%')
          .textAlign(TextAlign.Start)

        Row() {
          Column() {
            Text('链接补全')
              .fontSize(12)
              .fontWeight(FontWeight.Medium)
              .fontColor($r('app.color.font_primary'))
              .margin({ bottom: 4 })
            Text('将不完整链接补全为可访问链接')
              .fontSize(10)
              .fontColor($r('app.color.font_secondary'))
              .maxLines(2)
          }
          .layoutWeight(1)
          .alignItems(HorizontalAlign.Start)

          Column() {
            Text('链接清理')
              .fontSize(12)
              .fontWeight(FontWeight.Medium)
              .fontColor($r('app.color.font_primary'))
              .margin({ bottom: 4 })
            Text('移除表情、干扰文字等无关字符')
              .fontSize(10)
              .fontColor($r('app.color.font_secondary'))
              .maxLines(2)
          }
          .layoutWeight(1)
          .alignItems(HorizontalAlign.Start)
        }
        .width('100%')
        .margin({ bottom: 12 })
      }
      .width('100%')
      .margin({ top: 24 })
    }
    .width('92%')
    .padding(16)
    .backgroundColor($r('app.color.comp_background_primary'))
    .borderRadius($r('sys.float.corner_radius_level8'))
    .margin({ bottom: 16 })
  }
}