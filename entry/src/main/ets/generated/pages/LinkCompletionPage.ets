import { LinkProcessorModule } from '../view/LinkProcessorModule';
import { PracticalExamplesModule } from '../view/PracticalExamplesModule';
import { PracticalHistoryModule } from '../view/PracticalHistoryModule';

@Component
export struct LinkCompletionPage {
  private scroller: Scroller = new Scroller();

  build() {
    Scroll(this.scroller) {
      Column() {
        LinkProcessorModule()
        PracticalExamplesModule()
        PracticalHistoryModule()
      }
      .width('100%')
      .justifyContent(FlexAlign.Center)
      .alignItems(HorizontalAlign.Center)
    }
    .scrollable(ScrollDirection.Vertical)
    .scrollBar(BarState.Off)
    .height("100%")
    .width('100%')
    .align(Alignment.Top)
    .backgroundColor($r('app.color.page_bg_color'))
  }
}