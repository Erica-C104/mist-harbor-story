import { common } from '@kit.AbilityKit';
import { router } from '@kit.ArkUI';
import { EndingType, GameState } from '../model/StoryTypes';
import { clearSave, loadGame } from '../service/SaveService';

@Entry
@Component
struct Index {
  @State hasSave: boolean = false;
  @State finished: boolean = false;
  @State info: string = '';

  async aboutToAppear(): Promise<void> {
    const ctx = getContext(this) as common.UIAbilityContext;
    const s: GameState | null = await loadGame(ctx);
    if (s === null) {
      this.hasSave = false;
      this.finished = false;
      this.info = '';
      return;
    }
    this.hasSave = true;
    this.finished = s.ending !== EndingType.NONE;
    this.info = this.finished ? '上次已抵达结局' : `线索 ${s.clue} · 信任 ${s.trust} · 探索 ${s.visited.length}/8`;
  }

  async start(): Promise<void> {
    const ctx = getContext(this) as common.UIAbilityContext;
    await clearSave(ctx);
    router.pushUrl({ url: 'pages/Game' });
  }

  build() {
    Column() {
      Blank().height(90)
      Text('雾港的最后一封信').fontSize(30).fontColor('#F2E9D8').fontWeight(FontWeight.Bold)
      Text('一封没有寄件人的信 · 一段被雾藏起来的往事').fontSize(13).fontColor('#8FA0BF').margin({ top: 12 })
      Blank().height(56)

      Button('开始新旅程').width('78%').height(50).backgroundColor('#C9A227')
        .fontColor('#0E1420').borderRadius(10).fontWeight(FontWeight.Medium)
        .onClick(() => { this.start(); })

      if (this.hasSave) {
        Button(this.finished ? '查看上次结局' : '继续上次旅程')
          .width('78%').height(50).backgroundColor('#1E2A44').fontColor('#F2E9D8')
          .borderRadius(10).margin({ top: 14 })
          .onClick(() => {
            router.pushUrl({ url: this.finished ? 'pages/Ending' : 'pages/Game' });
          })
        Text(this.info).fontSize(12).fontColor('#7C8DA8').margin({ top: 12 })
      }

      Blank()
      Text('20240313108 陈怡').fontSize(12).fontColor('#3D4A63').margin({ bottom: 26 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#0E1420')
  }
}
