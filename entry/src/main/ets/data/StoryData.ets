import { Choice, EndingType, StoryNode } from '../model/StoryTypes';

export const STORY: StoryNode[] = [
  {
    id: 'n0',
    title: '序章 · 匿名信',
    text: '雾港的冬天来得比别处早。今天清晨，你在门缝里捡到一只没有寄件人的信封，里面只有一张照片和一句话：' +
      '「灯塔的灯，已经三年没有亮过了。」照片背面写着一个名字——老陈，雾港最后一班渡船的船夫。' +
      '你把信折好放进口袋，抬头看了看天色，雾正从海面上慢慢爬过来。',
    choices: [
      { id: 'c0a', text: '立刻赶往灯塔', nextId: 'n1a', clue: 1 },
      { id: 'c0b', text: '先去码头找老陈打听', nextId: 'n1b', trust: 1 }
    ]
  },
  {
    id: 'n1a',
    title: '灯塔门口',
    text: '灯塔立在礁石尽头，铁门上的锁已经锈成一块暗红。你摸了摸口袋——那把从父亲遗物里找到的铜钥匙还在。' +
      '海风从门缝里灌出来，带着煤油和铁锈的味道。',
    choices: [
      { id: 'c1a1', text: '用铜钥匙开门', nextId: 'n2', needItem: '铜钥匙' },
      { id: 'c1a2', text: '用力撬开锈锁', nextId: 'n2', clue: 1 },
      { id: 'c1a3', text: '绕到塔后的小门', nextId: 'n2' }
    ]
  },
  {
    id: 'n1b',
    title: '码头',
    text: '老陈蹲在船头补一张破网，看见你时手停了一下。「这个点儿，没人上灯塔。」他说，眼睛却没看你。' +
      '船篷下压着一只旧铁盒，样式和父亲留下的那只一模一样。',
    choices: [
      { id: 'c1b1', text: '追问昨晚他去了哪里', nextId: 'n2', clue: 1 },
      { id: 'c1b2', text: '先帮他补好漏水的船', nextId: 'n2', trust: 1, addItem: '铜钥匙' }
    ]
  },
  {
    id: 'n2',
    title: '塔顶 · 航海日志',
    text: '塔顶的桌子上摊着一本航海日志，纸页被潮气泡得发软。最后一页的日期停在三年零两个月前，' +
      '之后就全是空白，只有页脚反复出现同一个坐标。窗外，雾正一层层压下来。',
    choices: [
      { id: 'c2a', text: '独自把日志读完', nextId: 'n3', clue: 1, addItem: '航海日志' },
      { id: 'c2b', text: '合上日志，带走再说', nextId: 'n3', addItem: '航海日志' }
    ]
  },
  {
    id: 'n3',
    title: '底舱 · 录音带',
    text: '底舱的柜子里码着十几盘录音带，标签上写着日期。最上面那盘还带着体温似的，标签上是你的名字。' +
      '旁边的收音机居然还能通电。',
    choices: [
      { id: 'c3a', text: '把录音带放进收音机', nextId: 'n4', clue: 1 },
      { id: 'c3b', text: '先收进衣袋', nextId: 'n4', addItem: '录音带' }
    ]
  },
  {
    id: 'n4',
    title: '与老陈对峙',
    text: '老陈不知什么时候上了塔。他站在楼梯口，手里拎着那盏三年没亮的灯。「你都看见了。」他说，声音很轻。',
    choices: [
      { id: 'c4a', text: '把航海日志摊在他面前', nextId: 'n5', needItem: '航海日志', minClue: 2, clue: 1 },
      { id: 'c4b', text: '什么也不说，等他先开口', nextId: 'n5', clue: 1, trust: 1 }
    ]
  },
  {
    id: 'n5',
    title: '最终抉择',
    text: '潮水开始涨了。远处传来渡船的汽笛，一声，两声。老陈把灯放在桌上，等你开口。',
    choices: [
      { id: 'c5a', text: '报警，交出全部证据', nextId: 'n6a', needItem: '航海日志', minClue: 3, minTrust: 2 },
      { id: 'c5b', text: '报警，但隐去老陈的名字', nextId: 'n6b', minClue: 2 },
      { id: 'c5c', text: '谁都不告诉，独自出海', nextId: 'n6c' },
      { id: 'c5d', text: '烧掉信和日志，送他离开', nextId: 'n6b' }
    ]
  },
  {
    id: 'n6a',
    title: '结局 · 真相大白',
    text: '警笛穿过雾，把那艘船的名字写进了档案。凌晨四点，灯塔的灯重新亮起，光柱扫过海面，像一句迟到很久的回答。' +
      '老陈没有跑，他站在码头等你，手里拎着两杯热茶。',
    choices: [],
    ending: EndingType.TRUTH
  },
  {
    id: 'n6b',
    title: '结局 · 沉默的共犯',
    text: '你报了警，却把最关键的一页留在了口袋里。案子结了，灯塔依旧黑着。' +
      '第二年冬天，你又收到一只没有寄件人的信封，封口用的是同一种蜡。',
    choices: [],
    ending: EndingType.ACCOMPLICE
  },
  {
    id: 'n6c',
    title: '结局 · 雾中失踪',
    text: '你把船推离码头时，雾已经漫过船舷。后来有人在三十海里外捞到一只空船，' +
      '船头刻着两个字母，被海水磨得几乎看不清。灯塔的灯，从那以后再也没有亮过。',
    choices: [],
    ending: EndingType.LOST
  }
];
