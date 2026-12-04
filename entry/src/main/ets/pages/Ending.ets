import { common } from '@kit.AbilityKit';
import { router } from '@kit.ArkUI';
import { EndingType, GameState, StoryNode } from '../model/StoryTypes';
import { STORY } from '../data/StoryData';
import { clearSave, loadGame } from '../service/SaveService';

@Entry
@Component
struct Ending {
  @State game: GameState | null = null;
  @State title: string = '';
  @State body: string = '';
  @State accent: string = '#C9A227';

  async aboutToAppear(): Promise<void> {
    const ctx = getContext(this) as common.UIAbilityContext;
    const s = await loadGame(ctx);
    if (s === null) {
      router.replaceUrl({ url: 'pages/Index' });
      return;
    }
    this.game = s;
    const n: StoryNode | undefined = STORY.find((item: StoryNode) => item.ending === s.ending);
    if (n !== undefined) {
      this.title = n.title;
      this.body = n.text;
    }
    if (s.ending === EndingType.TRUTH) {
      this.accent = '#C9A227';
    } else if (s.ending === EndingType.ACCOMPLICE) {
      this.accent = '#6FB3A8';
    } else {
      this.accent = '#7C8DA8';
    }
  }

  async again(): Promise<void> {
    const ctx = getContext(this) as common.UIAbilityContext;
    await clearSave(ctx);
    router.replaceUrl({ url: 'pages/Index' });
  }

  build() {
    Column() {
      Blank().height(70)
      Text('— 结 局 —').fontSize(13).fontColor(this.accent).letterSpacing(6)
      Text(this.title).fontSize(28).fontColor('#F2E9D8').fontWeight(FontWeight.Bold).margin({ top: 18 })
      Text(this.body)
        .fontSize(15).lineHeight(28).fontColor('#DDE4EF')
        .padding({ left: 24, right: 24 }).margin({ top: 26 })

      if (this.game !== null) {
        Row({ space: 26 }) {
          Column() { Text(`${this.game.clue}`).fontSize(20).fontColor(this.accent); Text('线索').fontSize(12).fontColor('#7C8DA8') }
          Column() { Text(`${this.game.trust}`).fontSize(20).fontColor(this.accent); Text('信任').fontSize(12).fontColor('#7C8DA8') }
          Column() { Text(`${this.game.visited.length}`).fontSize(20).fontColor(this.accent); Text('探索节点').fontSize(12).fontColor('#7C8DA8') }
        }.margin({ top: 36 })
      }

      Blank()
      Button('再来一次').width('78%').height(48).backgroundColor(this.accent)
        .fontColor('#0E1420').borderRadius(10).onClick(() => { this.again(); })
      Button('回到首页').width('78%').height(48).backgroundColor('#1E2A44')
        .fontColor('#F2E9D8').borderRadius(10).margin({ top: 12, bottom: 40 })
        .onClick(() => { router.replaceUrl({ url: 'pages/Index' }); })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#0E1420')
  }
}
