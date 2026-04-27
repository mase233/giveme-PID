
import { LoadingStatus } from '../common/CommonEnums';
import { LoadingFailedView } from '../view/LoadingFailedView';
import LazyDataSource from '../util/LazyDataSource';
import { DataSource, DataSourceStyleAStyleA } from '../viewmodel/QuickLinkTemplateModuleData';
import { promptAction } from '@kit.ArkUI';
@Component
struct TitleSection {
  titleText: string = '';
  showArrow: boolean = false;
  onJump?: () => void;

  build() {
    Row() {
      Text(this.titleText)
        .fontSize(20)
        .fontWeight(FontWeight.Medium)
      Blank()
      if (this.showArrow) {
        Image($r('app.media.ic_public_arrow_right'))
          .width(24)
          .height(24)
          .onClick(() => this.onJump?.())
      }
    }
    .width('100%')
    .padding(16)
  }
}
@Component
struct ContentSection {
  image: Resource = $r('app.media.background');
  title: string = '';
  subtitle: string = '';
  onJump?: () => void;
  build() {
    Row() {
      Image(this.image)
        .width(48)
        .borderRadius(8)
      Column() {
        Text(this.title)
          .maxLines(1)
          .fontSize(16)
          .margin({ bottom: 8 })
        Text(this.subtitle)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .maxLines(2)
          .fontSize(14)
          .fontColor($r('app.color.font_tertiary_MultiInfo_PersonalAttention'))
      }
      .alignItems(HorizontalAlign.Start)
      .width('calc(100% - 56px)')
      .padding({ left: 8 })
    }
    .width('100%')
    .padding({
      bottom: 16,
      left: 16,
      right: 16,
      top: 16
    })
    .onClick(() => this.onJump?.())
  }
}

@Component
struct CardSection {
  @State private viewModel: DataSourceStyleAStyleA = DataSourceStyleAStyleA.getInstance();
  titleText: string = '';
  showArrow: boolean = false;
  image: Resource = $r('app.media.background');
  contentTitle: string = '';
  subtitle: string = '';
  onJump?: () => void;

  build() {
    Column() {
      TitleSection({
        titleText: this.titleText,
        showArrow: this.showArrow,
        onJump: this.onJump
      })
      ContentSection({
        image: this.image,
        title: this.contentTitle,
        subtitle: this.subtitle,
        onJump: this.onJump
      })
    }
    .width('100%')
  }
}

@Component
export struct QuickLinkTemplateModule {
  @State private viewModel: DataSourceStyleAStyleA = DataSourceStyleAStyleA.getInstance();
  @Consume('appPathStack') appPathStack: NavPathStack;
  @State loadingStatus: LoadingStatus = LoadingStatus.OFF;
  @State lazyDataSource: LazyDataSource<DataSource> = this.viewModel.lazyDataSource;

  jump(pageName: string = 'EmptyPagePathStack'): void {
    promptAction.showToast({
      message: '功能开发中，敬请期待',
      duration: 2000
    });
  }

  aboutToAppear() {
    this.loadResources();
  }

  loadResources(): void {
    this.loadingStatus = LoadingStatus.LOADING;
    this.viewModel.getResources().then(() => {
      this.loadingStatus = LoadingStatus.SUCCESS;
    }).catch(() => {
      this.loadingStatus = LoadingStatus.FAILED;
    });
  }

  build() {
    Column() {
      if (this.loadingStatus === LoadingStatus.FAILED) {
        LoadingFailedView(() => this.loadResources())
      }
      if (this.loadingStatus === LoadingStatus.SUCCESS) {
        Row() {
          LazyForEach(this.lazyDataSource,
            (item: DataSource, index: number) => {
              CardSection({
                titleText: item.getText(),
                showArrow: true,
                image: item.getImage(),
                contentTitle: item.getTitle(),
                subtitle: item.getSubTitle(),
                onJump: () => this.jump("QuickLinkTemplateModuleDetail" + index.toString())
              })
              if (index >= this.lazyDataSource.totalCount() - 1) {
                Divider()
                  .vertical(true)
                  .height(this.viewModel.getDividerHeight())
                  .color($r('sys.color.comp_divider'))
                  .strokeWidth(1)
              }
            }, (item: DataSource, index: number) => index + JSON.stringify(item))
        }
        .width('92%')
        .height(110)
        .backgroundColor($r('app.color.background_primary'))
        .borderRadius(this.viewModel.getBorderRadius())
        .justifyContent(FlexAlign.SpaceEvenly)
      }
    }
    .width('100%')
    .margin({ bottom: 8 })
  }
}