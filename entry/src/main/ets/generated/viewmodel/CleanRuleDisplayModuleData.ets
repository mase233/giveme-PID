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
@Observed
export class Data {
  private HouseTitles: string[][] = [['精装修三居室', '南北通透两房']];
  private HouseLayouts: string[][] = [['3室2厅', '2室1厅']];
  private HouseAreas: string[][] = [['120㎡', '89㎡']];
  private HouseCommunities: string[][] = [['阳光花园', '幸福里小区']];
  private HouseLocations: string[][] = [['朝阳区', '海淀区']];
  private HouseTags: string[][][] = [
    [['独卫', '独立阳台', '押一付一', '配套齐全'],
      ['独立单间', '可短租', '独卫', '押一付一'],
      ['独立单间', '独卫', '押一付一', '配套齐全'],
      ['直播看房', '押一付一', '在线签约', '南北通透'],
      ['独立单间', '精装修', '押一付一', '配套齐全']],
    [['独卫', '独立阳台', '押一付一', '配套齐全'],
      ['独立单间', '可短租', '独卫', '押一付一'],
      ['独立单间', '独卫', '押一付一', '配套齐全'],
      ['直播看房', '押一付一', '在线签约', '南北通透'],
      ['独立单间', '精装修', '押一付一', '配套齐全']],
    [['独卫', '独立阳台', '押一付一', '配套齐全'],
      ['独立单间', '可短租', '独卫', '押一付一'],
      ['独立单间', '独卫', '押一付一', '配套齐全'],
      ['直播看房', '押一付一', '在线签约', '南北通透'],
      ['独立单间', '精装修', '押一付一', '配套齐全']],
    [['独卫', '独立阳台', '押一付一', '配套齐全'],
      ['独立单间', '可短租', '独卫', '押一付一'],
      ['独立单间', '独卫', '押一付一', '配套齐全'],
      ['直播看房', '押一付一', '在线签约', '南北通透'],
      ['独立单间', '精装修', '押一付一', '配套齐全']]
  ];
  private HousePrices: string[][] = [['580万', '420万']];
  private HouseDistancesIcon: Resource[][] = [
    [$r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon')],
    [$r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon')],
    [$r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon')],
    [$r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon')]
  ];
  private HouseDistances: string[][] = [['距地铁站500米', '距公交站300米']];
  private HouseImages: Resource[][] = [
    [$r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon')],
    [$r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon')],
    [$r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon')],
    [$r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon'), $r('app.media.icon')]
  ];
  private HouseRecommends: string[][] = [['学区房', '满五唯一']];
  private Houses: DataSource[][] = [];

  constructor() {
    this.initRelatedHouses();
  }

  private initRelatedHouses(): void {
    for (let j = 0; j < this.HouseTitles.length; j++) {
      const demo_houses: DataSource[] = []
      for (let i = 0; i < this.HouseTitles[0].length; i++) {
        let house = new DataSource(
          this.HouseTitles[j][i],
          this.HouseLayouts[j][i],
          this.HouseAreas[j][i],
          this.HouseCommunities[j][i],
          this.HouseLocations[j][i],
          this.HouseTags[j][i],
          this.HousePrices[j][i],
          this.HouseDistancesIcon[j][i],
          this.HouseDistances[j][i],
          this.HouseImages[j][i],
          this.HouseRecommends[j][i]
        );
        demo_houses.push(house);
      }
      this.Houses.push(demo_houses)
    }
  }

  get relatedHouses(): DataSource[][] {
    return this.Houses;
  }
}

@Observed
export class DataSource {
  title: string;
  layout: string;
  area: string;
  community: string;
  location: string;
  tags: string[];
  price: string;
  distanceIcon: Resource;
  distance: string;
  image: Resource;
  recommend: string;

  constructor(title: string, layout: string, area: string, community: string, location: string,
    tags: string[], price: string, distanceIcon: Resource, distance: string, image: Resource,
    recommend: string) {
    this.title = title;
    this.layout = layout;
    this.area = area;
    this.community = community;
    this.location = location;
    this.tags = tags;
    this.price = price;
    this.distanceIcon = distanceIcon;
    this.distance = distance;
    this.image = image;
    this.recommend = recommend;
  }
}