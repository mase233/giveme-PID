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
import { CommonConstants } from '../common/CommonConstants';
import {
  Data, DataSource
} from '../viewmodel/CleanRuleDisplayModuleData';

@Component
export struct CleanRuleDisplayModule {
  @State titles: string[] = ['表情符号清理', 'URL参数清理', 'HTML标签清理', '空格格式化'];
  @State currentIndex: number = 0;
  private tabsController: TabsController = new TabsController();
  @State selectContents: string[] = ['全部规则', '常用规则', '自定义规则'];
  @State isSelected: boolean[] = [];
  @State model: Data =
    new Data();

  aboutToAppear(): void {
    for (let index = 0; index < this.selectContents.length; index++) {
      if (index === 0) {
        this.isSelected.push(true)
      } else {
        this.isSelected.push(false)
      }
    }
  }

  @Builder
  TabBuilder(index: number, title: string) {
    Column() {
      Text(title)
        .width(CommonConstants.FULL_PERCENT)
        .fontSize($r('app.integer.subtitle_text_S'))
        .fontColor(this.currentIndex === index ? $r('app.color.font_primary') : $r('app.color.font_secondary'))
        .fontWeight(this.currentIndex === index ? FontWeight.Bold : FontWeight.Medium)
        .textAlign(TextAlign.Center)
      if (this.currentIndex === index) {
        Line()
          .width('30%')
          .height(2)
          .borderRadius($r('sys.float.corner_radius_level4'))
          .backgroundColor($r('app.color.tab_indicator_Tab_List_HorizontalComplexGraphicTextDisplayItem'))
      }
    }
    .width(CommonConstants.FULL_PERCENT)
    .height(CommonConstants.FULL_PERCENT)
    .justifyContent(FlexAlign.SpaceBetween)
  }

  @Builder
  SelectItem(content: string, index: number) {
    Text(content)
      .fontSize($r('app.integer.caption_text_M'))
      .fontWeight(this.isSelected[index] === false ? FontWeight.Medium : FontWeight.Bold)
      .fontColor(this.isSelected[index] === false ? $r('app.color.font_secondary') :
        $r('app.color.select_text_active_Tab_List_HorizontalComplexGraphicTextDisplayItem'))
      .borderRadius($r('sys.float.corner_radius_level1'))
      .backgroundColor(this.isSelected[index] === false ?
        $r('app.color.select_background_inactive_Tab_List_HorizontalComplexGraphicTextDisplayItem') :
        $r('app.color.select_background_active_Tab_List_HorizontalComplexGraphicTextDisplayItem'))
      .padding(6)
      .margin({ left: 4, right: 4 })
      .onClick(() => {
        this.isSelected[index] = !this.isSelected[index]
      })
  }

  @Builder
  SelectRow() {
    Row() {
      ForEach(this.selectContents, (content: string, index: number) => {
        this.SelectItem(content, index)
      })
    }
    .width(CommonConstants.FULL_PERCENT)
    .height(40)
    .padding({ left: 12 })
  }

  build() {
    Column() {
      Tabs() {
        TabContent() {
          Column() {
            this.SelectRow()
            List_HorizontalComplexGraphicTextDisplayItem1({ model: $model })
          }
        }
        .tabBar(this.TabBuilder(0, this.titles[0]))

        TabContent() {
          Column() {
            this.SelectRow()
            List_HorizontalComplexGraphicTextDisplayItem2({ model: $model })
          }
        }
        .tabBar(this.TabBuilder(1, this.titles[1]))

        TabContent() {
          Column() {
            this.SelectRow()
            List_HorizontalComplexGraphicTextDisplayItem3({ model: $model })
          }
        }
        .tabBar(this.TabBuilder(2, this.titles[2]))

        TabContent() {
          Column() {
            this.SelectRow()
            List_HorizontalComplexGraphicTextDisplayItem4({ model: $model })
          }
        }
        .tabBar(this.TabBuilder(3, this.titles[3]))

        TabContent() {
        }
        .tabBar(this.TabBuilder(4, ''))
      }
      .width('auto')
      .height('auto')
      .scrollable(true)
      .barPosition(BarPosition.Start)
      .vertical(false)
      .barWidth(CommonConstants.FULL_PERCENT)
      .barHeight(20)
      .borderRadius($r('sys.float.corner_radius_level8'))
      .onChange((index: number) => {
        this.currentIndex = index
      })
    }
    .width('92%')
    .borderRadius($r('sys.float.corner_radius_level8'))
    .backgroundColor($r('app.color.comp_background_primary_trans'))
    .padding({ top: 12 })
    .margin({ bottom: "10vp" })
  }
}

@Component
export struct List_HorizontalComplexGraphicTextDisplayItem1 {
  @Link model: Data;
  @Consume('appPathStack') appPathStack: NavPathStack;

  build() {
    Column() {
      List({ space: 8 }) {
        ForEach(this.model.relatedHouses[0], (house: DataSource) => {
          ListItem() {
            RelatedHouseItem({ house: house })
              .width('100%')
              .padding({ left: 16, right: 16 })
          }
        })
      }
      .width(CommonConstants.FULL_PERCENT)
      .height('auto')
      .edgeEffect(EdgeEffect.Spring, { alwaysEnabled: true })
      .divider({ strokeWidth: 1, color: $r('app.color.comp_background_gray') })
    }
    .width('100%')
    .borderRadius(8)
    .margin({ bottom: 8 })
  }
}

@Component
export struct List_HorizontalComplexGraphicTextDisplayItem2 {
  @Link model: Data;
  @Consume('appPathStack') appPathStack: NavPathStack;

  build() {
    Column() {
      List({ space: 8 }) {
        ForEach(this.model.relatedHouses[1], (house: DataSource) => {
          ListItem() {
            RelatedHouseItem({ house: house })
              .width('100%')
              .padding({ left: 16, right: 16 })
          }
        })
      }
      .width(CommonConstants.FULL_PERCENT)
      .height('auto')
      .edgeEffect(EdgeEffect.Spring, { alwaysEnabled: true })
      .divider({ strokeWidth: 1, color: $r('app.color.comp_background_gray') })
    }
    .width('100%')
    .borderRadius(8)
    .margin({ bottom: 8 })
  }
}

@Component
export struct List_HorizontalComplexGraphicTextDisplayItem3 {
  @Link model: Data;
  @Consume('appPathStack') appPathStack: NavPathStack;

  build() {
    Column() {
      List({ space: 8 }) {
        ForEach(this.model.relatedHouses[2], (house: DataSource) => {
          ListItem() {
            RelatedHouseItem({ house: house })
              .width('100%')
              .padding({ left: 16, right: 16 })
          }
        })
      }
      .width(CommonConstants.FULL_PERCENT)
      .height('auto')
      .edgeEffect(EdgeEffect.Spring, { alwaysEnabled: true })
      .divider({ strokeWidth: 1, color: $r('app.color.comp_background_gray') })
    }
    .width('100%')
    .borderRadius(8)
    .margin({ bottom: 8 })
  }
}

@Component
export struct List_HorizontalComplexGraphicTextDisplayItem4 {
  @Link model: Data;
  @Consume('appPathStack') appPathStack: NavPathStack;

  build() {
    Column() {
      List({ space: 8 }) {
        ForEach(this.model.relatedHouses[3], (house: DataSource) => {
          ListItem() {
            RelatedHouseItem({ house: house })
              .width('100%')
              .padding({ left: 16, right: 16 })
          }
        })
      }
      .width(CommonConstants.FULL_PERCENT)
      .height('auto')
      .edgeEffect(EdgeEffect.Spring, { alwaysEnabled: true })
      .divider({ strokeWidth: 1, color: $r('app.color.comp_background_gray') })
    }
    .width('100%')
    .borderRadius(8)
    .margin({ bottom: 8 })
  }
}

@Component
export struct RelatedHouseItem {
  @ObjectLink house: DataSource;
  @Consume('appPathStack') appPathStack: NavPathStack;

  jump(pageName: string = 'EmptyPagePathStack'): void {
    promptAction.showToast({
      message: '功能开发中，敬请期待',
      duration: 2000
    });
  }

  build() {
    Row() {
      Image($r('app.media.startIcon'))
        .width(90)
        .height(80)
        .borderRadius(4)
        .objectFit(ImageFit.Cover)
      Column({ space: 4 }) {
        Text(this.house.title)
          .fontSize(12)
          .fontWeight(FontWeight.Medium)
          .maxLines(2)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
        Text(`${this.house.layout}·${this.house.area}·${this.house.community}·${this.house.location}`)
          .fontSize(10)
          .fontColor($r('app.color.text_secondary_Tab_List_HorizontalComplexGraphicTextDisplayItem'))
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
        Row({ space: 6 }) {
          ForEach(this.house.tags, (tag: string) => {
            Text(tag)
              .fontSize(10)
              .fontColor($r('app.color.tag_text_Tab_List_HorizontalComplexGraphicTextDisplayItem'))
              .backgroundColor($r('app.color.tag_background_Tab_List_HorizontalComplexGraphicTextDisplayItem'))
              .padding({
                left: 4,
                right: 4,
                top: 2,
                bottom: 2
              })
              .borderRadius(2)
          })
        }

        Text(`${this.house.price}元/月`)
          .fontSize(14)
          .fontColor($r('app.color.price_text_Tab_List_HorizontalComplexGraphicTextDisplayItem'))
          .fontWeight(FontWeight.Bold)
        Row() {
          Image(this.house.distanceIcon)
            .height(10)
          Text(this.house.distance)
            .fontSize(10)
            .fontColor($r('app.color.text_secondary_Tab_List_HorizontalComplexGraphicTextDisplayItem'))
            .padding({ left: 2 })
        }

        if (this.house.recommend !== '') {
          Text(this.house.recommend)
            .fontSize(8)
            .fontColor($r('app.color.recommend_text_Tab_List_HorizontalComplexGraphicTextDisplayItem'))
            .padding(2)
            .borderRadius(2)
            .backgroundColor($r('app.color.recommend_background_Tab_List_HorizontalComplexGraphicTextDisplayItem'))
        }
      }
      .layoutWeight(1)
      .padding({ left: 10 })
      .alignItems(HorizontalAlign.Start)
    }
    .width('100%')
    .padding({
      top: 8,
      bottom: 8,
    })
    .borderRadius(8)
    .justifyContent(FlexAlign.Center)
    .alignItems(VerticalAlign.Top)
    .onClick(() => {
      this.jump()
    })
  }
}