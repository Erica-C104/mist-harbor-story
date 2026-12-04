import { common } from '@kit.AbilityKit';
import { promptAction, router } from '@kit.ArkUI';
import { GameEngine } from '../model/GameEngine';
import { Choice, EndingType, GameState, StoryNode, FRESH_STATE } from '../model/StoryTypes';
import { STORY } from '../data/StoryData';
import { saveGame, loadGame } from '../service/SaveService';

@Entry
@Component
struct Game {
  private engine: GameEngine = new GameEngine(STORY);
  @State game: GameState = FRESH_STATE;
  @State node: StoryNode = STORY[0];

  async aboutToAppear(): Promise<void> {
    const ctx = getContext(this) as common.UIAbilityContext;
    const saved = await loadGame(ctx);
    if (saved !== null && saved.ending === EndingType.NONE) {
      this.game = this.engine.load(saved);
      this.node = this.engine.getNode();
    }
  }

  async pick(c: Choice): Promise<void> {
    try {
      const ns = this.engine.choose(c);
      this.game = ns;
      this.node = this.engine.getNode();
      const ctx = getContext(this) as common.UIAbilityContext;
      await saveGame(ctx, ns);
      if (ns.ending !== EndingType.NONE) {
        router.replaceUrl({ url: 'pages/Ending' });
      }
    } catch (e) {
      promptAction.showToast({ message: '这个选项现在还不能选' });
    }
  }

  build() {
    Column() {
      Row() {
        Text('‹').fontSize(26).fontColor('#8FA0BF').padding({ left: 16, right: 12 })
          .onClick(() => { router.back(); })
        Text(this.node.title).fontSize(16).fontColor('#F2E9D8').fontWeight(FontWeight.Medium)
        Blank()
        Text(`${this.game.visited.length}/8`).fontSize(13).fontColor('#8FA0BF').padding({ right: 16 })
      }
      .width('100%')
      .height(52)
      .alignItems(VerticalAlign.Center)

      Row() {
        Text(`线索 ${this.game.clue}`).fontSize(12).fontColor('#C9A227')
        Text(`信任 ${this.game.trust}`).fontSize(12).fontColor('#6FB3A8').margin({ left: 14 })
        Text(this.game.items.length > 0 ? `道具 ${this.game.items.join('、')}` : '道具 无')
          .fontSize(12).fontColor('#7C8DA8').margin({ left: 14 })
      }
      .width('100%')
      .padding({ left: 16, right: 16, bottom: 10 })

      Divider().color('#243349')

      Scroll() {
        Text(this.node.text)
          .fontSize(16)
          .lineHeight(30)
          .fontColor('#DDE4EF')
          .padding({ left: 18, right: 18, top: 22, bottom: 30 })
      }
      .layoutWeight(1)
      .width('100%')
      .align(Alignment.Top)

      Column({ space: 12 }) {
        ForEach(this.node.choices, (c: Choice) => {
          Button(this.engine.canChoose(c) ? c.text : `${c.text}（条件不足）`)
            .width('100%')
            .height(48)
            .fontSize(15)
            .fontColor(this.engine.canChoose(c) ? '#F2E9D8' : '#5A6A82')
            .backgroundColor(this.engine.canChoose(c) ? '#1E2A44' : '#151C2A')
            .borderRadius(10)
            .enabled(this.engine.canChoose(c))
            .onClick(() => { this.pick(c); })
        }, (c: Choice) => c.id)
      }
      .width('100%')
      .padding({ left: 16, right: 16, bottom: 24, top: 10 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#0E1420')
  }
}
