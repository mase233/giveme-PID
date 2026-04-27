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
import LazyDataSource from '../util/LazyDataSource';

export class DataSourceStyleAStyleA {
  private static instance: DataSourceStyleAStyleA;
  lazyDataSource: LazyDataSource<DataSource> = new LazyDataSource();
  static readonly IMAGES: Resource[] = [$r(('app.media.realImageGen_common_1'))];
  static readonly TEXTS: string[] = ['快速链接模板'];
  static readonly TITLES: string[] = ['快速链接模板'];
  static readonly SUBTITLES: string[] = ['使用预设模板快速生成链接'];

  constructor() {
  }

  public static getInstance(): DataSourceStyleAStyleA {
    if (!DataSourceStyleAStyleA.instance) {
      DataSourceStyleAStyleA.instance =
        new DataSourceStyleAStyleA();
    }
    return DataSourceStyleAStyleA.instance;
  }

  /**
   * Data loaded on current view converts network data into rendering data
   */
  getResources(): Promise<void> {
    /**
     * use your web request here
     */
    return new Promise((resolve: Function) => {
      const modelList: Array<DataSource> = [];
      for (let index = 0; index < DataSourceStyleAStyleA.IMAGES.length;
        index++) {
        modelList.push(new DataSource(
          DataSourceStyleAStyleA.IMAGES[index],
          DataSourceStyleAStyleA.TEXTS[index],
          DataSourceStyleAStyleA.TITLES[index],
          DataSourceStyleAStyleA.SUBTITLES[index]));
      }
      this.lazyDataSource.pushArrayData(modelList);
      resolve();
    });
  }

  getDividerHeight(): number {
    return 40;
  }

  getBorderRadius(): number {
    return 12;
  }
}

export class DataSource {
  private image: Resource;
  private text: string;
  private title: string;
  private subtitle: string;

  constructor(image: Resource, text: string, title: string, subtitle: string) {
    this.image = image;
    this.text = text;
    this.title = title;
    this.subtitle = subtitle;
  }

  getImage(): Resource {
    return this.image;
  }

  getText(): string {
    return this.text;
  }

  getTitle(): string {
    return this.title;
  }

  getSubTitle(): string {
    return this.subtitle;
  }
}